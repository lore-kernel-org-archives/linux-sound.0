Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041862;
	b=tWyRL9x0iA9cNghyH8NNCgtCl+5zBgBgcrLMolDWX1gSrMBvdHy7dioxrQJMyEyyj/8e
	 VVx22dp1r15ng4rsBVg3OhlvvCTJ0mYFIDQFHPDdA/1hMjVhPMl/GjZ4oGO5BZ8IuWQZZ
	 Bn6Rk8ac4lIzEHYPvhLOz0ZN/FdfH8i8Bl2S0Xh6AuzjzyE87JoNBJ8aybaAo8iRuQ9cG
	 kJ0oj1d40iwlasmraSXPOi51bPomm/vYhDof38mf+bMOe+n2S7KISLjqIrepGz5kA8wBu
	 vcGQWpEzj6LXC6zAcs5DERe45unTv1QXWG0vuIk5Qk6Qgw2u6s+WhYwQl1kKoxPYDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
	b=ooia0DQtr7ACxZWh2LTyBszRC8ENQp4739Hz5UQ214DeEXIEAP1esUPqaz4JCL61jD5V
	 GUCKXKpEqNoEMf0ZS8XMMdco52KnPgI8xUX2hHFnOHoX/Of82aiPsWeMAes9Y//P5EZNg
	 7ZE+OyAZM8fSYcZKWUzw74YqMF04gz4QKa0h7wVMzQ3MZb4Tl5rdl7ZcrnOCaMRrf2TaR
	 79T6Uy9zwlYCtt7AmG0h9WqetPRC3J/JlHvep39gAytb/DbZ90V37pBREu0LxkMAcZ5fk
	 IH9re2hb24Pr6umG9kIddA476UnfcoKCWH/ZbqCdtIU7PmyiS+y/1AWj1rfqBoVQgtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHE8sp/w";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC30606A334
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC30606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHE8sp/w
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so19626565e9.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041860; x=1798646660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
        b=KHE8sp/wI2zRFkGbEYjt0bctthd0iBEuvGWm6fDAtsuqEL0Jcu3wMVP4+Vq4TK3ozF
         v1bY6mukGPBdxNCsCmztRxy6brRJ9dhOItLmJMf8eFyikjyeKQ4t/horFX+zBIAdNCEb
         Pony7bYSy8QEgNUnqY0akGjdALfF0FwWFoOdnzu4Vi1bQZKcElDw17YmUx0VrBQ1l5SY
         cxF+T5T8uS+RzTJuCek6qF+7HUrUFQMJxkcsNE00Ckwm0FY/W/f/7zvBHM7rKBgw6hPW
         10xoQby7IYltguqpVOnJYprwtgdfthhq+MxWpjlpfwp6UfqwO9m2UR4aNGg3Y9LZ6eeP
         3i3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041860; x=1798646660;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
        b=1DwtGDBRZeXwqyab8hsd1BVA3zaXRvEou44zOU/Yktz2QADnWZKjXc4tjICswLe4UA
         t/27z/gChQreSnfn71Vy5q6gAUaAJ5V4kd+spfjL43VOOHmDL7HQbwG66FaG/LvsOekD
         vYr+SasHYfuxJbRBHRz7Cy15omIGQPrEWU/Jm2k1HE+hKULlqrh4gWbkcWaSQYRFypzu
         NkW8/GrfFNbX1t8ZmoscOn3HIq8UBaSiD6eJv61TUQmi5+4y6o49D6b55PCVk+I68MxZ
         nmlAdAc7fbs3UxMIER4LZuw0Ap0CVOe/XzRbtC0ity4r1eLOa/08wHGi7HhMCaxYzG9W
         Gu6Q==
X-Gm-Message-State: AB4q+uHdNwcP+CF8TDEwAJdCPrB7c3ZFn0wN5ZQjgUj9QGmUGIDvCSW9
	Txiq/KqJuw9BCe1l961/vkHWgTotkb0HiUEqeb9HwgxqGzLpHhbTR7xq
X-Gm-Gg: AZFdTZfTtprDfF0r2ffV8MJ8vWIwwNqWSYVgwnTUVg+Nbyyp2DNNr7QMnp0msimjLho
	nWHmP0vVm21dVLa67u58awiXORz1CtlG8eSbY1ZQehoL0ijjDpaMQjfhw+kihQUTmMkXG5JUHh8
	Uyd3G9ATsVoBAbDw/hqa5TOwgLaIu4wPgbxcH0ExiymzPlKBAR6Zwi3YTHDtFaSiF2xSEuauMsy
	4CyoFzIv44yVeTcNB6jYZ7TwnUWL0HSk4iEoAJQqPp9yhJ85GCaBrsA0amJIVTjI+sudBa8V5D+
	ubvSWMRCwf/QdhSA99m8DWuS704/2q9AEsyG+JNgcuxGF1Y77kSeapRrNqFDznaQobtFJCprjcN
	gMGcS+b+2s5lNpjTXsM5rmXtOj6eSmL1+lnCZMOfgfpthEaLbp47auVhDobWO/5lkbtbtRT0okv
	uLDwPj2dnuZ2PgBgRxrM6pzXLjGGWByWmdFrzpUDqlwWP8dzH0wUSH0d9Mxu6Hht2T0nRMZnudM
	VDstfM80g/nnH5ccRqisU3dXCcWk0ChQIIDKss8dmMYK5MnqqfS07JMBEQ+yw24/NDa2IgiSayM
	0as2ySDUsb5RPxgzB4BbZu1WGUpnoCylrXEZPA4YgJwozmiNRKZ7MwYBXOhkh5dI689BKmeTkxl
	CaGjplsFZamlPfl9s/kt2qAozN+RmZbLzpGjspG4=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr112788575e9.10.1798041860131;
        Wed, 23 Dec 2026 08:04:20 -0800 (PST)
Received: from MarcoLenovo (p200300e2671721007da7a1f123d1852f.dip0.t-ipconnect.de. [2003:e2:6717:2100:7da7:a1f1:23d1:852f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm309510485e9.11.2026.12.23.08.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:04:19 -0800 (PST)
From: Marco Lents <lentsmarco@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable the subwoofers on Lenovo Yoga C930
Date: Wed, 23 Dec 2026 17:03:04 +0100
Message-ID: <20261223160304.13588-1-lentsmarco@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The Lenovo Yoga C930 (81C4, codec SSID 17aa:3812) has two subwoofers next
to its regular speakers.  They stay silent because nothing sets up the two
smart amps that drive them.

The amps, one per subwoofer, sit at addresses 0x31 and 0x32 behind the I2C
master of the ALC298 codec and are programmed through coefs 0x22-0x26,
similar to the Samsung laptops with this codec.  The audio comes from pin
0x17, which the BIOS marks as not connected.  The codec only feeds the
amps while the config default register of that pin, in the hardware and
not just in the driver, says that it is a built-in speaker.

Add a fixup that corrects the pin config, programs the amps and routes the
subwoofers to DAC 0x02 and the regular speakers and the headphones to DAC
0x03.  The regular speakers sound muffled on DAC 0x02.  Rename the two DAC
volumes as alc285_fixup_thinkpad_x1_gen7() does, so that sound servers
only use the Master volume and don't turn the subwoofers down.

The amp settings were recorded from the Windows driver (Realtek
6.0.1.8472) running in a VM with the audio device passed through, by
logging the CORB in QEMU.  The registers fit the Maxim MAX98373: 82 of the
84 that Windows writes are defined in sound/soc/codecs/max98373.h.  The
chip was not identified by reading its revision ID or by opening the
laptop.  59 of the recorded values equal the defaults listed in
max98373-i2c.c, so reset the amps and write only the 20 settings that
differ.  Left out are two readback registers and what looks like access to
a test register (0x21ff, 0x2180).  The values select I2S at 48 kHz, other
rates were not tested.

Windows runs both DACs at the same level, too, but adds an equalizer in
software.  Without it the sound is rather heavy in the low mids.

Tested on a Yoga C930 with kernel 6.18.63 and the AVS driver: cold boot,
playback, headphone plug and unplug, suspend and resume.  Volume control
and playback after a pause were tested with an earlier version of this
patch that wrote all recorded registers.  Not tested with snd_hda_intel.

The analysis tooling, the code and this description were written with
Claude Code (claude-opus-5-6) in a long interactive session; I ran all
tests on the hardware and judged the results by ear.

Signed-off-by: Marco Lents <lentsmarco@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 120 ++++++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343..7aa5068 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2289,6 +2289,120 @@ static void alc298_lg_gram_style_init_amps(struct hda_codec *codec)
 	spec->gen.pcm_playback_hook = alc298_lg_gram_style_playback_hook;
 }
 
+/* Lenovo Yoga C930: the two subwoofers are driven by two smart amps behind the
+ * codec's I2C master, fed by pin 0x17.  They match the MAX98373, see
+ * sound/soc/codecs/max98373.h.  The values were recorded from the Windows
+ * driver; only those that differ from the chip's defaults are set here.
+ */
+static void alc298_yoga_c930_write_amp(struct hda_codec *codec,
+				       unsigned short reg, unsigned short val)
+{
+	int i;
+
+	alc_write_coef_idx(codec, 0x23, reg);
+	alc_write_coef_idx(codec, 0x24, 0);
+	alc_write_coef_idx(codec, 0x25, val);
+	alc_write_coef_idx(codec, 0x26, 0xb011);
+
+	/* reads back 0xf011 while the transfer is running */
+	for (i = 0; i < 20; i++) {
+		if (alc_read_coef_idx(codec, 0x26) != 0xf011)
+			return;
+		usleep_range(100, 200);
+	}
+	codec_dbg(codec, "yoga_c930: amp write 0x%04x timed out\n", reg);
+}
+
+static void alc298_yoga_c930_init_amps(struct hda_codec *codec)
+{
+	static const unsigned short init_seq[][2] = {
+		{ 0x2024, 0xc4 }, /* PCM format: I2S, 32 bit slots */
+		{ 0x2028, 0x85 }, /* speaker path 48 kHz, I/V sense 24 kHz */
+		{ 0x202a, 0x01 }, /* second input of the mono mix: channel 1 */
+		{ 0x202b, 0x01 }, /* PCM input on */
+		{ 0x202c, 0x01 }, /* PCM output (I/V sense) on */
+		{ 0x203d, 0x04 }, /* digital volume */
+		{ 0x203e, 0x04 }, /* speaker path gain */
+		{ 0x203f, 0x03 }, /* DSP config, DC blocker on */
+		{ 0x2046, 0xa7 }, /* I/V sense filters */
+		{ 0x2047, 0x03 }, /* I/V sense on */
+		{ 0x2052, 0x10 }, /* supply voltage measurement: filter */
+		{ 0x2056, 0x01 }, /* supply voltage measurement: on */
+		{ 0x20d1, 0x0a }, /* dynamic headroom tracking: config */
+		{ 0x20d3, 0x0b }, /* dynamic headroom tracking: release */
+		{ 0x20d4, 0x01 }, /* dynamic headroom tracking: on */
+		{ 0x2043, 0x01 }, /* speaker amp on */
+		{ 0x20ff, 0x01 }, /* chip on */
+	};
+	static const struct {
+		unsigned short addr;
+		unsigned short tx_hiz;	/* 0x2020: I/V sense slot in use */
+		unsigned short tx_src;	/* 0x2022: I/V sense source */
+		unsigned short mix;	/* 0x2029: channel to play */
+	} amps[] = {
+		{ 0x31, 0xfd, 0x11, 0x40 },
+		{ 0x32, 0xfe, 0x00, 0x00 },
+	};
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(amps); i++) {
+		alc_write_coef_idx(codec, 0x22, amps[i].addr);
+		alc298_yoga_c930_write_amp(codec, 0x2000, 0x01); /* reset */
+	}
+	usleep_range(10000, 11000);
+
+	for (i = 0; i < ARRAY_SIZE(amps); i++) {
+		alc_write_coef_idx(codec, 0x22, amps[i].addr);
+		alc298_yoga_c930_write_amp(codec, 0x2020, amps[i].tx_hiz);
+		alc298_yoga_c930_write_amp(codec, 0x2022, amps[i].tx_src);
+		alc298_yoga_c930_write_amp(codec, 0x2029, amps[i].mix);
+		for (j = 0; j < ARRAY_SIZE(init_seq); j++)
+			alc298_yoga_c930_write_amp(codec, init_seq[j][0],
+						   init_seq[j][1]);
+	}
+}
+
+static void alc298_fixup_lenovo_yoga_c930(struct hda_codec *codec,
+					  const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x17, 0x90170141 }, /* subwoofers */
+		{ }
+	};
+	static const hda_nid_t conn[] = { 0x0c, 0x0d }; /* exclude 0x06 */
+	/* The subwoofers need DAC 0x02 for themselves: the speakers sound
+	 * muffled on it.  Speakers and headphones share DAC 0x03.
+	 */
+	static const hda_nid_t preferred_pairs[] = {
+		0x14, 0x03, 0x17, 0x02, 0x21, 0x03, 0
+	};
+	struct alc_spec *spec = codec->spec;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+		spec->gen.preferred_dacs = preferred_pairs;
+		break;
+	case HDA_FIXUP_ACT_BUILD:
+		/* Unique names, so that sound servers leave the two DACs alone
+		 * and use only the Master volume, see
+		 * alc285_fixup_thinkpad_x1_gen7()
+		 */
+		rename_ctl(codec, "Front Playback Volume", "DAC1 Playback Volume");
+		rename_ctl(codec, "Bass Speaker Playback Volume", "DAC2 Playback Volume");
+		break;
+	case HDA_FIXUP_ACT_INIT:
+		/* the codec feeds the amps only if 0x17 is a built-in speaker
+		 * in its own config register, not just in the driver's
+		 */
+		snd_hda_codec_write(codec, 0x17, 0,
+				    AC_VERB_SET_CONFIG_DEFAULT_BYTES_3, 0x90);
+		alc298_yoga_c930_init_amps(codec);
+		break;
+	}
+}
+
 static void alc298_fixup_samsung_amp_v2_2_amps(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4678,6 +4792,7 @@ enum {
 	ALC287_FIXUP_LEGION_S7_15IMH05_AMP,
 	ALC287_FIXUP_YOGA7_14ITL_SPEAKERS,
 	ALC298_FIXUP_LENOVO_C940_DUET7,
+	ALC298_FIXUP_LENOVO_YOGA_C930,
 	ALC287_FIXUP_LENOVO_YOGA_BOOK_9I,
 	ALC287_FIXUP_LENOVO_YOGA_PRO7,
 	ALC287_FIXUP_LENOVO_XPAD_HEADSET_JACK,
@@ -7077,6 +7192,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC269_FIXUP_HEADSET_MODE,
 	},
+	[ALC298_FIXUP_LENOVO_YOGA_C930] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc298_fixup_lenovo_yoga_c930,
+	},
 	[ALC298_FIXUP_LENOVO_C940_DUET7] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_lenovo_c940_duet7,
@@ -8870,6 +8989,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	HDA_CODEC_QUIRK(0x17aa, 0x38d6, "Lenovo Yoga Pro 9 16IMH9", ALC287_FIXUP_TAS2781_I2C),
 	HDA_CODEC_QUIRK(0x17aa, 0x3855, "Legion 7 16ITHG6", ALC287_FIXUP_LEGION_16ITHG6),
 	SND_PCI_QUIRK(0x17aa, 0x3811, "Legion S7 15IMH05", ALC287_FIXUP_LEGION_S7_15IMH05_AMP),
+	HDA_CODEC_QUIRK(0x17aa, 0x3812, "Lenovo Yoga C930", ALC298_FIXUP_LENOVO_YOGA_C930),
 	SND_PCI_QUIRK(0x17aa, 0x3813, "Legion 7i 15IMHG05", ALC287_FIXUP_LEGION_15IMHG05_SPEAKERS),
 	SND_PCI_QUIRK(0x17aa, 0x3818, "Lenovo C940 / Yoga Duet 7", ALC298_FIXUP_LENOVO_C940_DUET7),
 	SND_PCI_QUIRK(0x17aa, 0x3819, "Lenovo 13s Gen2 ITL", ALC287_FIXUP_13S_GEN2_SPEAKERS),
-- 
2.54.0

