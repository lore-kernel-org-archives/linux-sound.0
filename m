Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818419;
	b=YTO+3uj9/w1HZGi1M2Zm0ehkYolq6Bof70Pa6lrfNBNO6dF4VxnhWR+uALMamvCwsYBp
	 aHjT5H+TACOmiBi41YWsH9RQ0ZjAcbYop6zeklAGvD8Y6YS0Et/6ao+V5NTXV64j4bJMq
	 x9McX1YqSx/JXDmZ+lWqclC/3rDLV8zXgSyE+8e52ob1D+cutgIzMFNhKq0mq0yES35kB
	 lhPV0rtt67MkJEUVjtvGc0gjjKFKQTExmN8SmCP/k6/HfSVDzz1eO9BYEJ5frM2Hbml/2
	 ZohsG3UUEyXLYgC565m8sJ5nV4Ihui6JvytDGdBsJP16u1WDQcouKZ9b1Qgo+rYSdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818419;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=BZqmG/bamcM0tqsAk/2m63UGmuJAzU4DYiA/2CRlsQM=;
	b=EbtYmz/zAtHyiXTQWh2iAo/iQDsNEISe3QRsmK3CttwNgiGylAmk+/S9ZczO7By3dJS/
	 NPMhW2oVGRxWinsDfc3pdlo1Y07iMnn6Z/DmQo5jxRZOhYIA0Mo0E31S0G4tUWiwRS1vI
	 IOl6lH4HUNDnitNxLn0vAuZsLe/NmwCHcIx2U7rremyaNUb3P0tcoDZCVverfnNxNvs73
	 XdNCShiPKlmyx3FK0mYlVeWJqhEXbDyxIAPu4piT2Hz2ExgA43DZk0lLSmKg3/7O+TO9+
	 suKmGW5X3VP1G2lqWb84yQjDZXZ0oF/fBwq9PSSLvwTdz9Zf5zFUhoLxzcnf1KwMOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=fGYjCJMt;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD236606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD236606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=fGYjCJMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796818412; bh=BZqmG/bamcM0tqsAk/2m63UGmuJAzU4DYiA/2CRlsQM=;
	h=From:To:Cc:Subject:Date:From;
	b=fGYjCJMtg4X2Ur7jIvla5Q1WEiTsXUL3PF1i/l0IyuIgNiq1Swg/8vZTF+AEJPFKh
	 F1UjtV3F9mYR4lYt5EVWuDCUcrHlwWHImybjpk+ZFWJCcFIwwg1y9XzKMU4BWQp/a4
	 6sA1e3AWZMPD4cqlqLPrsBM03vnirXo1NwCf7MUA=
Received: from fews01-sea.riseup.net (fews01-sea-pn.riseup.net [10.0.1.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jkvrD4GfHz9sWp;
	Wed,  9 Dec 2026 12:13:32 +0000 (UTC)
X-Riseup-User-ID: DAC0BCD5A3EC987BFDC498974119ED9A1BD6D51D181BE1BC5DD866A3A1F32F19
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews01-sea.riseup.net (Postfix) with ESMTPSA id 4jkvr93K6Zz1yn2;
	Wed,  9 Dec 2026 12:13:29 +0000 (UTC)
From: Rafael Diniz <rafael@riseup.net>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rafael Diniz <rafael@riseup.net>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org
Subject: [PATCH v6] ASoC: wm8731: activate the interface after the inputs, before the outputs
Date: Wed,  9 Dec 2026 12:13:14 +0000
Message-ID: <20261209121316.1052729-1-rafael@riseup.net>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The datasheet's power-up sequence powers everything but the outputs,
sets the other registers, activates the digital audio interface and
clears OUTPD last.  The driver has ACTIVE as a supply widget of its own,
which DAPM powers ahead of the ADC and DAC, so every stream start powers
a converter up under an active interface.

With the codec as clock provider at 96 kHz from a 12 MHz crystal (USB
mode), as on the AudioInjector stereo card for the Raspberry Pi, about
one capture start in five then leaves the ADC delivering its DC offset
and noise at their usual levels but no signal, until the interface is
deactivated and activated again.  Both orders reproduce it on a running
codec over I2C: the driver's start order (interface active, then the ADC
powered up) went deaf in 1 of 8 trials, and powering the ADC down and up
under an active interface in 2 of 8.  Activating the interface with the
ADC already powered stayed healthy in 42 of 42.

Power the ADC and DAC from one supply with the interface inactive, and
set ACTIVE at the last step before the outputs.  DAPM powers supplies
first, then the microphone bias, the output mixer, the line input and
the ADC, so OUTPD moves from the output mixer to an output driver widget
of its own, which DAPM powers after all of them.  For capture the ADC's
POST_PMU sets ACTIVE, after the microphone and line inputs; for playback
the output driver's PRE_PMU sets it, before OUTPD is cleared, unless the
converters are down (the line bypass alone).  When the outputs are
already up for the line bypass, the DAC's POST_PMU sets it.  The supply
sets ADCPD and DACPD through on_val and off_val, with no event of its
own.  A subsequence orders it after the oscillator going up and before
it going down.

Powering down is the reverse, with one limit.  ACTIVE is one bit for
both directions, and clearing it under a running stream with the codec
as clock provider swapped the capture channels in 38 of 52 cycles on
that card.  So it is cleared only once the other direction is down as
well: by the output driver's POST_PMD, right after OUTPD, when nothing
is capturing, and by the ADC's PRE_PMD, the first step, when nothing is
playing.  The DAC's PRE_PMD clears it when playback stops while the line
bypass keeps the outputs up.  The ADC and DAC events keep two flags for
this.  The events run on any power change, a mixer switch as well as a
stream start, and a second stream finds the converters powered and the
interface left as it is.

The register writes traced on that card follow the datasheet's order:
oscillator, ADC and DAC, ACTIVE for capture, with MICPD cleared before
ACTIVE when the microphone input is selected; oscillator, ADC and DAC,
ACTIVE, then OUTPD for playback; OUTPD, ACTIVE, ADC and DAC, oscillator
when playback stops.  When one direction stops while the other runs,
nothing is written and ACTIVE stays set.  Starting playback under the
line bypass, with the outputs already up, sets ACTIVE after the
converters from the DAC's event, and playback stopping under the line
bypass clears ACTIVE from the DAC's event before the converters go down,
with the outputs left up; the line bypass alone powers only the outputs.
The card's machine driver keeps the line input powered; with its route
corrected in a test build, capture from the line input traces as
oscillator, ADC and DAC, LINEINPD, ACTIVE, and going down as ACTIVE,
LINEINPD, ADC and DAC, oscillator; the microphone input the same way,
with MICPD.

Tested on a Raspberry Pi 4 with that card, 6.18.60 (Raspberry Pi kernel,
where the driver is the same as here): after each of 30 daemon restarts,
each a fresh capture and playback start with nothing in user space
cycling the interface, the capture decoded a test transmission from a
second station; before this patch about one start in five came up deaf.
Built with W=1 on mainline.

The analysis, the I2C reproducers, the patch and this changelog were
written with Claude Code (Claude Opus 5.5) from the reported fault, the
kernel sources and the reviews of v2 to v5, and the tool ran the
hardware tests on the submitter's test setup at the submitter's
direction.

Fixes: 8a27bd9a3318 ("ASoC: Manage WM8731 ACTIVE bit as a supply widget")
Link: https://github.com/raspberrypi/linux/issues/7776
Signed-off-by: Rafael Diniz <rafael@riseup.net>
---
Changes in v6:
- The Converters supply sets ADCPD and DACPD through on_val/off_val; its
  event is gone (Charles).
- ACTIVE is cleared right after OUTPD when nothing is capturing, and as
  the ADC goes down when nothing is playing, so powering down is the
  reverse of powering up (Charles).  It still can't move to the output
  driver alone: a capture-only stream never powers the outputs, and
  clearing ACTIVE under a running capture swaps its channels.

v5 and its review: https://lore.kernel.org/linux-sound/axfl0Y5eKT+M5pml@opensource.cirrus.com/

 sound/soc/codecs/wm8731.c | 129 +++++++++++++++++++++++++++++++++++---
 sound/soc/codecs/wm8731.h |  11 ++++
 2 files changed, 130 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/wm8731.c b/sound/soc/codecs/wm8731.c
index f22f57b05..eba99ba6b 100644
--- a/sound/soc/codecs/wm8731.c
+++ b/sound/soc/codecs/wm8731.c
@@ -167,18 +167,126 @@ SOC_DAPM_SINGLE("HiFi Playback Switch", WM8731_APANA, 4, 1, 0),
 static const struct snd_kcontrol_new wm8731_input_mux_controls =
 SOC_DAPM_ENUM("Input Select", wm8731_insel_enum);
 
+/*
+ * The datasheet's power-up sequence powers everything but the outputs, sets
+ * the other registers, activates the digital audio interface and powers the
+ * outputs last; powering down is the reverse.  With the codec as clock
+ * provider at 96 kHz (12 MHz crystal, USB mode), powering the ADC up under an
+ * active interface left it, about one time in five, delivering its DC offset
+ * and noise but no signal, until the interface was deactivated and activated
+ * again.
+ *
+ * So a supply powers the ADC and DAC with the interface inactive, and the
+ * interface is activated at the last step before the outputs: after the ADC
+ * for capture, which DAPM powers after the microphone and line inputs, and
+ * before the output drivers (OUTPD) for playback.  When the outputs are
+ * already up, for the line bypass, the DAC activates it.  The subsequence
+ * puts the supply after the oscillator going up and before it going down.
+ *
+ * ACTIVE is one bit for both directions, and clearing it under a running
+ * stream with the codec as clock provider swaps the capture channels, so it
+ * is cleared only when the other direction is down too: right after OUTPD
+ * when nothing is capturing, and first thing, as the ADC goes down, when
+ * nothing is playing.  The DAC clears it when playback stops with the
+ * outputs kept up by the line bypass.
+ */
+#define WM8731_PWR_CONVERTERS	(WM8731_PWR_ADCPD | WM8731_PWR_DACPD)
+
+static void wm8731_set_active(struct snd_soc_component *component, bool on)
+{
+	snd_soc_component_update_bits(component, WM8731_ACTIVE,
+				      WM8731_ACTIVE_ACTIVE,
+				      on ? WM8731_ACTIVE_ACTIVE : 0);
+}
+
+static int wm8731_adc_event(struct snd_soc_dapm_widget *w,
+			    struct snd_kcontrol *kcontrol, int event)
+{
+	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
+	struct wm8731_priv *wm8731 = snd_soc_component_get_drvdata(component);
+
+	switch (event) {
+	case SND_SOC_DAPM_POST_PMU:
+		wm8731->adc_up = true;
+		wm8731_set_active(component, true);
+		break;
+	case SND_SOC_DAPM_PRE_PMD:
+		wm8731->adc_up = false;
+		if (!wm8731->dac_up)
+			wm8731_set_active(component, false);
+		break;
+	}
+	return 0;
+}
+
+static int wm8731_dac_event(struct snd_soc_dapm_widget *w,
+			    struct snd_kcontrol *kcontrol, int event)
+{
+	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
+	struct wm8731_priv *wm8731 = snd_soc_component_get_drvdata(component);
+
+	switch (event) {
+	case SND_SOC_DAPM_POST_PMU:
+		wm8731->dac_up = true;
+		/* Otherwise the outputs' own event activates it */
+		if (!(snd_soc_component_read(component, WM8731_PWR) &
+		      WM8731_PWR_OUTPD))
+			wm8731_set_active(component, true);
+		break;
+	case SND_SOC_DAPM_PRE_PMD:
+		wm8731->dac_up = false;
+		/* Only left set if the outputs stay up for the line bypass */
+		if (!wm8731->adc_up)
+			wm8731_set_active(component, false);
+		break;
+	}
+	return 0;
+}
+
+static int wm8731_outputs_event(struct snd_soc_dapm_widget *w,
+				struct snd_kcontrol *kcontrol, int event)
+{
+	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
+	struct wm8731_priv *wm8731 = snd_soc_component_get_drvdata(component);
+
+	switch (event) {
+	case SND_SOC_DAPM_PRE_PMU:
+		/* Not for the line bypass alone, with the converters down */
+		if (!(snd_soc_component_read(component, WM8731_PWR) &
+		      WM8731_PWR_CONVERTERS))
+			wm8731_set_active(component, true);
+		break;
+	case SND_SOC_DAPM_POST_PMD:
+		if (!wm8731->adc_up)
+			wm8731_set_active(component, false);
+		break;
+	}
+	return 0;
+}
+
 static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] = {
-SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
 SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
-SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
+{	/* ADCPD and DACPD together */
+	.id = snd_soc_dapm_supply, .name = "Converters", .subseq = 1,
+	.reg = WM8731_PWR, .shift = 2, .mask = 0x3,
+	.on_val = 0, .off_val = 0x3,
+},
+SND_SOC_DAPM_MIXER("Output Mixer", SND_SOC_NOPM, 0, 0,
 	&wm8731_output_mixer_controls[0],
 	ARRAY_SIZE(wm8731_output_mixer_controls)),
-SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
+SND_SOC_DAPM_OUT_DRV_E("Outputs", WM8731_PWR, 4, 1, NULL, 0,
+		       wm8731_outputs_event,
+		       SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
+SND_SOC_DAPM_DAC_E("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0,
+		   wm8731_dac_event,
+		   SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
 SND_SOC_DAPM_OUTPUT("LOUT"),
 SND_SOC_DAPM_OUTPUT("LHPOUT"),
 SND_SOC_DAPM_OUTPUT("ROUT"),
 SND_SOC_DAPM_OUTPUT("RHPOUT"),
-SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
+SND_SOC_DAPM_ADC_E("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0,
+		   wm8731_adc_event,
+		   SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
 SND_SOC_DAPM_MUX("Input Mux", SND_SOC_NOPM, 0, 0, &wm8731_input_mux_controls),
 SND_SOC_DAPM_PGA("Line Input", WM8731_PWR, 0, 1, NULL, 0),
 SND_SOC_DAPM_MICBIAS("Mic Bias", WM8731_PWR, 1, 1),
@@ -199,8 +307,8 @@ static int wm8731_check_osc(struct snd_soc_dapm_widget *source,
 static const struct snd_soc_dapm_route wm8731_intercon[] = {
 	{"DAC", NULL, "OSC", wm8731_check_osc},
 	{"ADC", NULL, "OSC", wm8731_check_osc},
-	{"DAC", NULL, "ACTIVE"},
-	{"ADC", NULL, "ACTIVE"},
+	{"DAC", NULL, "Converters"},
+	{"ADC", NULL, "Converters"},
 
 	/* output mixer */
 	{"Output Mixer", "Line Bypass Switch", "Line Input"},
@@ -208,10 +316,11 @@ static const struct snd_soc_dapm_route wm8731_intercon[] = {
 	{"Output Mixer", "Mic Sidetone Switch", "Mic Bias"},
 
 	/* outputs */
-	{"RHPOUT", NULL, "Output Mixer"},
-	{"ROUT", NULL, "Output Mixer"},
-	{"LHPOUT", NULL, "Output Mixer"},
-	{"LOUT", NULL, "Output Mixer"},
+	{"Outputs", NULL, "Output Mixer"},
+	{"RHPOUT", NULL, "Outputs"},
+	{"ROUT", NULL, "Outputs"},
+	{"LHPOUT", NULL, "Outputs"},
+	{"LOUT", NULL, "Outputs"},
 
 	/* input mux */
 	{"Input Mux", "Line In", "Line Input"},
diff --git a/sound/soc/codecs/wm8731.h b/sound/soc/codecs/wm8731.h
index 8d5a7a9ca..f7dbcd4dc 100644
--- a/sound/soc/codecs/wm8731.h
+++ b/sound/soc/codecs/wm8731.h
@@ -33,6 +33,14 @@ struct snd_pcm_hw_constraint_list;
 #define WM8731_ACTIVE   0x09
 #define WM8731_RESET	0x0f
 
+/* WM8731_PWR */
+#define WM8731_PWR_ADCPD	0x0004
+#define WM8731_PWR_DACPD	0x0008
+#define WM8731_PWR_OUTPD	0x0010
+
+/* WM8731_ACTIVE */
+#define WM8731_ACTIVE_ACTIVE	0x0001
+
 #define WM8731_CACHEREGNUM 	10
 
 #define WM8731_SYSCLK_MCLK 0
@@ -52,6 +60,9 @@ struct wm8731_priv {
 	int sysclk_type;
 	int playback_fs;
 	bool deemph;
+	/* Whether the ADC and DAC widgets are up, for the ACTIVE bit */
+	bool adc_up;
+	bool dac_up;
 
 	struct mutex lock;
 };

base-commit: 441d6a9067353d1473fd2f22e0cc1bf9c40a5953
-- 
2.47.3

