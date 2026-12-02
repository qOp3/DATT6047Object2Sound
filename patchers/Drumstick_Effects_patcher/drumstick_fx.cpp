#include "drumstick_fx.h"

namespace drumstick_fx {

/****************************************************************************************
Copyright (c) 2023 Cycling '74

The code that Max generates automatically and that end users are capable of
exporting and using, and any associated documentation files (the “Software”)
is a work of authorship for which Cycling '74 is the author and owner for
copyright purposes.

This Software is dual-licensed either under the terms of the Cycling '74
License for Max-Generated Code for Export, or alternatively under the terms
of the General Public License (GPL) Version 3. You may use the Software
according to either of these licenses as it is most appropriate for your
project on a case-by-case basis (proprietary or not).

A) Cycling '74 License for Max-Generated Code for Export

A license is hereby granted, free of charge, to any person obtaining a copy
of the Software (“Licensee”) to use, copy, modify, merge, publish, and
distribute copies of the Software, and to permit persons to whom the Software
is furnished to do so, subject to the following conditions:

The Software is licensed to Licensee for all uses that do not include the sale,
sublicensing, or commercial distribution of software that incorporates this
source code. This means that the Licensee is free to use this software for
educational, research, and prototyping purposes, to create musical or other
creative works with software that incorporates this source code, or any other
use that does not constitute selling software that makes use of this source
code. Commercial distribution also includes the packaging of free software with
other paid software, hardware, or software-provided commercial services.

For entities with UNDER 200k USD in annual revenue or funding, a license is hereby
granted, free of charge, for the sale, sublicensing, or commercial distribution
of software that incorporates this source code, for as long as the entity's
annual revenue remains below 200k USD annual revenue or funding.

For entities with OVER 200k USD in annual revenue or funding interested in the
sale, sublicensing, or commercial distribution of software that incorporates
this source code, please send inquiries to licensing (at) cycling74.com.

The above copyright notice and this license shall be included in all copies or
substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

Please see
https://support.cycling74.com/hc/en-us/articles/360050779193-Gen-Code-Export-Licensing-FAQ
for additional information

B) General Public License Version 3 (GPLv3)
Details of the GPLv3 license can be found at: https://www.gnu.org/licenses/gpl-3.0.html
****************************************************************************************/

// global noise generator
Noise noise;
static const int GENLIB_LOOPCOUNT_BAIL = 100000;


// The State struct contains all the state and procedures for the gendsp kernel
typedef struct State {
	CommonState __commonstate;
	Delay m_tmp_delay_8;
	Delay m_tmp_delay_5;
	Delay m_tmp_delay_4;
	Delay m_tmp_delay_6;
	Delay m_tmp_delay_7;
	Delay m_tmp_delay_10;
	Delay m_tmp_delay_9;
	Delta __m_delta_13;
	Phasor __m_phasor_12;
	Phasor __m_phasor_14;
	SineCycle __m_cycle_11;
	SineData __sinedata;
	int __exception;
	int vectorsize;
	t_sample samplerate;
	t_sample m_base_freq_3;
	t_sample __m_slide_15;
	t_sample m_tilt_roll_1;
	t_sample m_tilt_pitch_2;
	t_sample samples_to_seconds;
	t_sample __m_latch_19;
	// re-initialize all member variables;
	inline void reset(t_param __sr, int __vs) {
		__exception = 0;
		vectorsize = __vs;
		samplerate = __sr;
		m_tilt_roll_1 = ((t_sample)0.5);
		m_tilt_pitch_2 = ((t_sample)0.5);
		m_base_freq_3 = ((int)220);
		m_tmp_delay_4.reset("m_tmp_delay_4", ((int)2048));
		m_tmp_delay_5.reset("m_tmp_delay_5", ((int)2048));
		m_tmp_delay_6.reset("m_tmp_delay_6", ((int)2048));
		m_tmp_delay_7.reset("m_tmp_delay_7", ((int)2048));
		m_tmp_delay_8.reset("m_tmp_delay_8", ((int)2000));
		m_tmp_delay_9.reset("m_tmp_delay_9", ((int)2000));
		m_tmp_delay_10.reset("m_tmp_delay_10", ((int)2000));
		__m_cycle_11.reset(samplerate, 0);
		samples_to_seconds = (1 / samplerate);
		__m_phasor_12.reset(0);
		__m_delta_13.reset(0);
		__m_phasor_14.reset(0);
		__m_slide_15 = 0;
		__m_latch_19 = 0;
		genlib_reset_complete(this);
		
	};
	// the signal processing routine;
	inline int perform(t_sample ** __ins, t_sample ** __outs, int __n) {
		vectorsize = __n;
		const t_sample * __in1 = __ins[0];
		t_sample * __out1 = __outs[0];
		t_sample * __out2 = __outs[1];
		if (__exception) {
			return __exception;
			
		} else if (( (__in1 == 0) || (__out1 == 0) || (__out2 == 0) )) {
			__exception = GENLIB_ERR_NULL_BUFFER;
			return __exception;
			
		};
		t_sample tmp_mul_197 = (m_tilt_roll_1 * ((int)300));
		samples_to_seconds = (1 / samplerate);
		t_sample iup_16 = (1 / maximum(1, fabs(((int)30))));
		t_sample idown_17 = (1 / maximum(1, fabs(((int)30))));
		int min_18 = (-1);
		t_sample tmp_sub_193 = (m_tilt_pitch_2 - ((t_sample)0.5));
		t_sample tmp_mul_194 = (tmp_sub_193 * ((int)4));
		t_sample tmp_exp2_195 = exp2(tmp_mul_194);
		t_sample tmp_mul_196 = (m_base_freq_3 * tmp_exp2_195);
		t_sample tmp_div_151 = safediv(samplerate, tmp_mul_196);
		t_sample tmp_mul_118 = (tmp_mul_196 * ((t_sample)2.7559999999999998));
		t_sample tmp_div_152 = safediv(samplerate, tmp_mul_118);
		int min_20 = (-1);
		// the main sample loop;
		while ((__n--)) {
			const t_sample in1 = (*(__in1++));
			t_sample tmp_tap1_132 = m_tmp_delay_4.read_step(((int)1491));
			t_sample tmp_tap1_137 = m_tmp_delay_5.read_step(((int)1422));
			t_sample tmp_add_140 = (tmp_tap1_132 + tmp_tap1_137);
			t_sample tmp_mul_142 = (tmp_add_140 * ((t_sample)0.20000000000000001));
			t_sample tmp_tap1_122 = m_tmp_delay_6.read_step(((int)1557));
			t_sample tmp_tap1_127 = m_tmp_delay_7.read_step(((int)1617));
			t_sample tmp_add_139 = (tmp_tap1_122 + tmp_tap1_127);
			t_sample tmp_mul_141 = (tmp_add_139 * ((t_sample)0.20000000000000001));
			__m_cycle_11.freq(((t_sample)0.25));
			t_sample tmp_cycle_187 = __m_cycle_11(__sinedata);
			t_sample tmp_cycleindex_188 = __m_cycle_11.phase();
			t_sample tmp_mul_189 = (tmp_cycle_187 * tmp_mul_197);
			t_sample tmp_add_190 = (tmp_mul_189 + ((int)400));
			t_sample tmp_tap1_192 = m_tmp_delay_8.read_linear(tmp_add_190);
			t_sample tmp_add_144 = (tmp_tap1_192 + tmp_mul_142);
			t_sample tmp_mul_133 = (tmp_tap1_132 * ((t_sample)0.90000000000000002));
			t_sample tmp_mul_138 = (tmp_tap1_137 * ((t_sample)0.90000000000000002));
			t_sample tmp_phasor_172 = __m_phasor_12(((int)24000), samples_to_seconds);
			t_sample tmp_delta_173 = __m_delta_13(tmp_phasor_172);
			int tmp_lt_174 = (tmp_delta_173 < ((int)1));
			t_sample tmp_mul_123 = (tmp_tap1_122 * ((t_sample)0.90000000000000002));
			t_sample tmp_mul_128 = (tmp_tap1_127 * ((t_sample)0.90000000000000002));
			t_sample tmp_phasor_177 = __m_phasor_14(((t_sample)2.3330000000000002), samples_to_seconds);
			t_sample tmp_rsub_178 = (((int)1) - tmp_phasor_177);
			t_sample tmp_pow_179 = safepow(tmp_rsub_178, ((int)3));
			t_sample tmp_rsub_180 = (((int)1) - tmp_pow_179);
			t_sample tmp_mul_181 = (tmp_rsub_180 * ((t_sample)0.29999999999999999));
			t_sample tmp_add_182 = (tmp_mul_181 + ((t_sample)0.69999999999999996));
			__m_slide_15 = fixdenorm((__m_slide_15 + (((tmp_add_182 > __m_slide_15) ? iup_16 : idown_17) * (tmp_add_182 - __m_slide_15))));
			t_sample tmp_slide_183 = __m_slide_15;
			t_sample tmp_mul_185 = (tmp_add_144 * tmp_slide_183);
			t_sample tmp_clamp_146 = ((tmp_mul_185 <= min_18) ? min_18 : ((tmp_mul_185 >= ((int)1)) ? ((int)1) : tmp_mul_185));
			t_sample out2 = tmp_clamp_146;
			t_sample tmp_add_147 = (in1 + ((int)0));
			t_sample tmp_mul_166 = (tmp_add_147 * ((int)1));
			t_sample tmp_mul_148 = (tmp_mul_166 * ((t_sample)0.14999999999999999));
			t_sample tmp_mul_149 = (tmp_mul_166 * ((t_sample)0.25));
			t_sample tmp_add_150 = (tmp_mul_148 + tmp_mul_149);
			t_sample tmp_tap1_155 = m_tmp_delay_9.read_linear(tmp_div_151);
			t_sample tmp_mul_156 = (tmp_tap1_155 * ((t_sample)0.98499999999999999));
			t_sample tmp_add_153 = (tmp_add_150 + tmp_mul_156);
			t_sample tmp_tap1_159 = m_tmp_delay_10.read_linear(tmp_div_152);
			t_sample tmp_add_161 = (tmp_tap1_155 + tmp_tap1_159);
			t_sample tmp_mul_162 = (tmp_add_161 * ((t_sample)0.34999999999999998));
			t_sample tmp_add_163 = (tmp_add_150 + tmp_mul_162);
			t_sample tmp_mul_164 = (tmp_add_163 * ((t_sample)0.5));
			t_sample tmp_add_165 = (((int)0) + tmp_mul_164);
			t_sample tmp_mul_167 = (tmp_add_165 * ((t_sample)1.2));
			t_sample tmp_tanh_168 = tanh(tmp_mul_167);
			t_sample tmp_mul_169 = (tmp_tanh_168 * ((int)32768));
			t_sample tmp_round_170 = round(tmp_mul_169);
			t_sample tmp_div_171 = (tmp_round_170 * ((t_sample)3.0517578125e-05));
			__m_latch_19 = ((tmp_lt_174 != 0) ? tmp_div_171 : __m_latch_19);
			t_sample tmp_latch_175 = __m_latch_19;
			t_sample tmp_mul_176 = (tmp_latch_175 * ((t_sample)0.5));
			t_sample tmp_add_143 = (tmp_mul_176 + tmp_mul_141);
			t_sample tmp_mul_184 = (tmp_add_143 * tmp_slide_183);
			t_sample tmp_clamp_145 = ((tmp_mul_184 <= min_20) ? min_20 : ((tmp_mul_184 >= ((int)1)) ? ((int)1) : tmp_mul_184));
			t_sample out1 = tmp_clamp_145;
			t_sample tmp_add_129 = (tmp_mul_176 + tmp_mul_133);
			t_sample tmp_add_134 = (tmp_mul_176 + tmp_mul_138);
			t_sample tmp_add_119 = (tmp_mul_176 + tmp_mul_123);
			t_sample tmp_add_124 = (tmp_mul_176 + tmp_mul_128);
			t_sample tmp_mul_160 = (tmp_tap1_159 * ((t_sample)0.98499999999999999));
			t_sample tmp_add_157 = (tmp_add_150 + tmp_mul_160);
			m_tmp_delay_4.write(tmp_add_129);
			m_tmp_delay_10.write(tmp_add_157);
			m_tmp_delay_9.write(tmp_add_153);
			m_tmp_delay_8.write(tmp_mul_176);
			m_tmp_delay_7.write(tmp_add_124);
			m_tmp_delay_6.write(tmp_add_119);
			m_tmp_delay_5.write(tmp_add_134);
			m_tmp_delay_4.step();
			m_tmp_delay_5.step();
			m_tmp_delay_6.step();
			m_tmp_delay_7.step();
			m_tmp_delay_8.step();
			m_tmp_delay_9.step();
			m_tmp_delay_10.step();
			// assign results to output buffer;
			(*(__out1++)) = out1;
			(*(__out2++)) = out2;
			
		};
		return __exception;
		
	};
	inline void set_tilt_roll(t_param _value) {
		m_tilt_roll_1 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_tilt_pitch(t_param _value) {
		m_tilt_pitch_2 = (_value < 0 ? 0 : (_value > 1 ? 1 : _value));
	};
	inline void set_base_freq(t_param _value) {
		m_base_freq_3 = (_value < 50 ? 50 : (_value > 2000 ? 2000 : _value));
	};
	
} State;


///
///	Configuration for the genlib API
///

/// Number of signal inputs and outputs

int gen_kernel_numins = 1;
int gen_kernel_numouts = 2;

int num_inputs() { return gen_kernel_numins; }
int num_outputs() { return gen_kernel_numouts; }
int num_params() { return 3; }

/// Assistive lables for the signal inputs and outputs

const char *gen_kernel_innames[] = { "in1" };
const char *gen_kernel_outnames[] = { "out1", "out2" };

/// Invoke the signal process of a State object

int perform(CommonState *cself, t_sample **ins, long numins, t_sample **outs, long numouts, long n) {
	State* self = (State *)cself;
	return self->perform(ins, outs, n);
}

/// Reset all parameters and stateful operators of a State object

void reset(CommonState *cself) {
	State* self = (State *)cself;
	self->reset(cself->sr, cself->vs);
}

/// Set a parameter of a State object

void setparameter(CommonState *cself, long index, t_param value, void *ref) {
	State *self = (State *)cself;
	switch (index) {
		case 0: self->set_base_freq(value); break;
		case 1: self->set_tilt_pitch(value); break;
		case 2: self->set_tilt_roll(value); break;
		
		default: break;
	}
}

/// Get the value of a parameter of a State object

void getparameter(CommonState *cself, long index, t_param *value) {
	State *self = (State *)cself;
	switch (index) {
		case 0: *value = self->m_base_freq_3; break;
		case 1: *value = self->m_tilt_pitch_2; break;
		case 2: *value = self->m_tilt_roll_1; break;
		
		default: break;
	}
}

/// Get the name of a parameter of a State object

const char *getparametername(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].name;
	}
	return 0;
}

/// Get the minimum value of a parameter of a State object

t_param getparametermin(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].outputmin;
	}
	return 0;
}

/// Get the maximum value of a parameter of a State object

t_param getparametermax(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].outputmax;
	}
	return 0;
}

/// Get parameter of a State object has a minimum and maximum value

char getparameterhasminmax(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].hasminmax;
	}
	return 0;
}

/// Get the units of a parameter of a State object

const char *getparameterunits(CommonState *cself, long index) {
	if (index >= 0 && index < cself->numparams) {
		return cself->params[index].units;
	}
	return 0;
}

/// Get the size of the state of all parameters of a State object

size_t getstatesize(CommonState *cself) {
	return genlib_getstatesize(cself, &getparameter);
}

/// Get the state of all parameters of a State object

short getstate(CommonState *cself, char *state) {
	return genlib_getstate(cself, state, &getparameter);
}

/// set the state of all parameters of a State object

short setstate(CommonState *cself, const char *state) {
	return genlib_setstate(cself, state, &setparameter);
}

/// Allocate and configure a new State object and it's internal CommonState:

void *create(t_param sr, long vs) {
	State *self = new State;
	self->reset(sr, vs);
	ParamInfo *pi;
	self->__commonstate.inputnames = gen_kernel_innames;
	self->__commonstate.outputnames = gen_kernel_outnames;
	self->__commonstate.numins = gen_kernel_numins;
	self->__commonstate.numouts = gen_kernel_numouts;
	self->__commonstate.sr = sr;
	self->__commonstate.vs = vs;
	self->__commonstate.params = (ParamInfo *)genlib_sysmem_newptr(3 * sizeof(ParamInfo));
	self->__commonstate.numparams = 3;
	// initialize parameter 0 ("m_base_freq_3")
	pi = self->__commonstate.params + 0;
	pi->name = "base_freq";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_base_freq_3;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 50;
	pi->outputmax = 2000;
	pi->exp = 0;
	pi->units = "";		// no units defined
	// initialize parameter 1 ("m_tilt_pitch_2")
	pi = self->__commonstate.params + 1;
	pi->name = "tilt_pitch";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_tilt_pitch_2;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	// initialize parameter 2 ("m_tilt_roll_1")
	pi = self->__commonstate.params + 2;
	pi->name = "tilt_roll";
	pi->paramtype = GENLIB_PARAMTYPE_FLOAT;
	pi->defaultvalue = self->m_tilt_roll_1;
	pi->defaultref = 0;
	pi->hasinputminmax = false;
	pi->inputmin = 0;
	pi->inputmax = 1;
	pi->hasminmax = true;
	pi->outputmin = 0;
	pi->outputmax = 1;
	pi->exp = 0;
	pi->units = "";		// no units defined
	
	return self;
}

/// Release all resources and memory used by a State object:

void destroy(CommonState *cself) {
	State *self = (State *)cself;
	genlib_sysmem_freeptr(cself->params);
		
	delete self;
}


} // drumstick_fx::
