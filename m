Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438790;
	b=P5kVYCApMYwJQhaOkIanrjCZBZ6JolamMARDwi7aRrIedsYRWxoCvOS3xwS5Mc/vVOR1
	 XxmwlaOyNmX+G3D1ubBPm7LtK9+zjoOGb2fwzBxr0eSI+oDs12jBpEgxT4o286xHe34HJ
	 V+8LjBXmiOba85z1SQ1OaUSYEUZK4UlYA/YDMdiMCgtP21zLfd1mlX8mcYjMsr5zG23uO
	 moykbpfInwcte+YsbLAI96HUhV53g+mherTFXjTciNCpd13z2FOmcRCARxJYJ40y7VJMH
	 n4WuxPqSOu+OtpqpR4ZTARAvcjjwdghHP/2rJLKWv511zI6BDD3FIqO8kjW5J8hCOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
	b=Tm4LfcP+0A0pA0cW9QPqnbGkYcSN44yiyCcuCGaNRG3Buc2ZlTn7g8ODNDZYo43uIeZ1
	 PQseSPhgUZqJ9vLCCwb1AF2DwAGYtlB7e5fUhmUEM/AK45QEhJGZijgiq5A6k73JINDyA
	 1m7gLkXAE+bJ4iPPSyJ/r4m0lKjzgVi8pxwugfrUNbXu2/YMcVikE3/AdON0V5g+uIx0B
	 YnPOi5rkA6yik+MQMtDa7QGx/0QLGKm50xirf+XnSxHowzXPswRyiyy4dKwl3ymDYIF02
	 NBXRPHA/pyhEarfT8aa/b+YzyYChGem3Av98h+z0+BZzX1MRVvjXLn4T1Bnr3lXEVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KETHTgKs;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29917606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29917606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KETHTgKs
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8479f46ecd8so942114a34.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438788; x=1798043588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
        b=KETHTgKsZU2OEo5rlw4cQM263mOo5q3GggimD7vtV9du2qnprJTXV83ivtHBciKrYQ
         VR4sEcgxOHXv/rIqQnKwX4+HDd2eoprV1C0zg11o3Rn1dpYhnzRRcyBV/Gg1RsYJtFZf
         jaNJcmL4dgojxHCmlsrq9l9YEKYGR8HUmZYXLWsou7KS3i3MjjzajpSt0Tg1/9heKWc3
         F4fKuGo2Rm6nD7uNfX2/XWQ64bw7Umo2cMB8NsewYFz0I7g0OvZ8zt3d07LXpQg2oHEY
         BkZHSdqtXdVuSI7hfx5FF64RZofyXCKkpEY7RCDfJ6D1E/yWzMSxJ7mGPmyQom5BKz9y
         G3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438788; x=1798043588;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
        b=1i+vTzY9H67YzvUYDGS4mZ/cpviQVHES3TqcHo9AYtPkYShQ7CfFO2TVZwTCglDDC/
         +2pnxFpjpoZ1W+i5x0MsyqJQ48sWR2JYouTkXPicqjs4E974q+ERTK3zAxVAM/U8ispi
         5btsbNNMcl8P1S1UEMnB3wCcCtCI71FB7oWjv0E4BbYGGkXacDhvw/LUgaf5hkuzLwHp
         SUpz00l5T2D1GQNj4ajvh+Z+b1p8hdGGYVkFsqgjvFybxysFYp2Hbc5PG72OTc8ymAn7
         gCq985WsCzjfV6pVXUWEmGITWacL96uqCx4E8BRTH/eDnspbevAxnr7GNoxjBUEcnEUp
         41ZA==
X-Forwarded-Encrypted: i=1; AL+hErHJ1HtpjzUrXBD84Elvx2eXvqI9V9OR1fHwrCeG5JwhDWImFaNoqaL1qVz4VoWSWQNGBiVQSUNKGTTU2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Fl1MzuU8nUXcj4uvsmHm8rh2erid9y5xORn7ElCaPvG03RJt
	h7X+cozxdgjdxcCgj1MNVsizHWTVmRmt2gsTlKQ1y+S30C6ZjqsTXf7B
X-Gm-Gg: AZFdTZdGs2VXbylM07XIqVk5SwRvLT3F0U4E/I55+8JfYVU2+l0NCa3qkBRrraR7QXk
	WzifgynT7PTgiK+bA2wjVTRFEXK0yZaO47+MCNsrBL0dSp/bTZVKiBu80E9e9bmr51i6oHU+RVL
	JjeRqqDGvBiIAKo0whjg4PvCTYPUjur2m2TxlwuU39HRJXvh5uQmf8DFK5cLt2ljtPILdYsSw6M
	cnWu1qnwp/K2hggNm0/08Rf7yBCMyJwlik3x3NpqzIuho6I5yyKYYWZMdh3llXpDAgFfG+Mov+V
	+V1/TxvQQ1BbxT9t9cfYjtYdo8Q3pcrl+fUwlh8nG5p1Ghtxz5Aijtkn2I0DgmiUfJjIFNEq3vZ
	2SF10gn5+gd5YyCjY1sknF/ZpCMZn9iuMR7wzXdOKm3tUhP/G+KtnRHB1mnLHbp6Yigxghla+XS
	PiaImDQy6cxDXY22AAYNMtf+n6PdU4WXb4WZNH9k8xLoeBsIA4Rt9XsQJNgTOcQwMQlDy90gFEf
	NglhU2WBt/o6cgNCU/AH0pF7tE3Bh4aoOfa1TNzAGi5jviR2unjiYqSBjEAbT4aN1yDdK7q6ir9
	Y3rsF5L04FtHlDlc6YHyQF5sQjbBMxZQs9dA7VLEvJid62vkyi50Au+JSGsJvcI/whn20KrJD+R
	jzd++Hk7GOm54vL0sO14NZNc7Nq/DHzKAAirBpEEsbFm8bg==
X-Received: by 2002:a05:6830:270b:b0:81f:138e:77a0 with SMTP id 46e09a7af769-8661cc8d509mr2124855a34.24.1797438787896;
        Wed, 16 Dec 2026 08:33:07 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net. [174.20.121.108])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596146f07sm6073616a34.5.2026.12.16.08.33.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:07 -0800 (PST)
Message-ID: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
Date: Wed, 16 Dec 2026 10:33:06 -0600
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tim Helgeson <timrs2998@gmail.com>
Subject: [PATCH] ASoC: Intel: avs: Limit volume module lookup to the control's
 widget
To: Cezary Rojewski <cezary.rojewski@intel.com>,
 Liam Girdwood <liam.r.girdwood@linux.intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, Mark Brown
 <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, amade@asmblr.net,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: es-ES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Tim Helgeson <timrs2998@gmail.com>

avs_get_volume_module() walks every active path of the device and
returns the first peakvol or gain module whose ctl_id equals the id
of the control. The ids come from the topology, default to 0 and are
meaningful only within one path template, see
avs_get_module_control(). The paths of all cards are on
adev->path_list, so a volume or mute control of one card reads and
writes a module of another card.

On a Google Pixelbook Go (max98373 speakers, DMIC) each topology has
one volume control and neither sets an id [1][2], so both are 0. With
only capture running:

  amixer -c DMIC cset name='DMIC Volume' 100%
  arecord -D hw:DMIC,0 -f S16_LE -c 2 -r 48000 rec.wav &
  amixer -c MAX98373 cget name='DSP Volume'   # 2147483647, max 1073741823
  amixer -c MAX98373 cset name='DSP Volume' 0 # recording goes silent
  amixer -c DMIC cget name='DMIC Volume'      # 0

With both streams running, both controls act on the module of the
stream that was started first: 'DSP Volume' changes the microphone
gain, or 'DMIC Volume' changes the speaker gain and can set it to
twice its maximum.

Search only the path created from the template of the widget the
control belongs to.

Found, fixed and described with the help of an AI coding assistant
(Claude Code).

Fixes: ff04437f6dcd ("ASoC: Intel: avs: Fix module lookup")
Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/i2s/max98373-tplg.xml#L120 [1]
Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/dmic/dmic-tplg.xml#L571 [2]
Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
---
Tested on a Google Pixelbook Go with 7.3.8 (Fedora 7.3.8-300.fc45,
snd-soc-avs rebuilt with this patch, W=1 clean): capture only, and
playback with capture in both start orders, with the default and the
obsolete card names. control.c is identical in 7.3.8 and in this base.

Not tested: the mute controls (no topology here has one), other
boards, a build of for-next itself.

 sound/soc/intel/avs/control.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/sound/soc/intel/avs/control.c b/sound/soc/intel/avs/control.c
index 370069247..2f862410e 100644
--- a/sound/soc/intel/avs/control.c
+++ b/sound/soc/intel/avs/control.c
@@ -21,14 +21,20 @@ static struct avs_dev *avs_get_kcontrol_adev(struct snd_kcontrol *kcontrol)
 	return to_avs_dev(dev);
 }
 
-static struct avs_path_module *avs_get_volume_module(struct avs_dev *adev, u32 id)
+static struct avs_path_module *avs_get_volume_module(struct avs_dev *adev,
+						     struct snd_kcontrol *kctl, u32 id)
 {
+	struct snd_soc_dapm_widget *w = snd_soc_dapm_kcontrol_to_widget(kctl);
 	struct avs_path *path;
 	struct avs_path_pipeline *ppl;
 	struct avs_path_module *mod;
 
 	guard(spinlock)(&adev->path_list_lock);
 	list_for_each_entry(path, &adev->path_list, node) {
+		/* Control ids are valid only within the path template of a widget. */
+		if (path->template->owner != w->priv)
+			continue;
+
 		list_for_each_entry(ppl, &path->ppl_list, node) {
 			list_for_each_entry(mod, &ppl->mod_list, node) {
 				guid_t *type = &mod->template->cfg_ext->type;
@@ -59,7 +65,7 @@ int avs_control_volume_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_value
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_ipc_peakvol_get_volume(adev, active_module->module_id,
 						 active_module->instance_id, &dspvols,
@@ -105,7 +111,7 @@ int avs_control_volume_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_value
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_peakvol_set_volume(adev, active_module, mc, input);
 		if (ret)
@@ -142,7 +148,7 @@ int avs_control_mute_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *u
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_ipc_peakvol_get_mute(adev, active_module->module_id,
 					       active_module->instance_id, &dspmutes,
@@ -188,7 +194,7 @@ int avs_control_mute_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *u
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_peakvol_set_mute(adev, active_module, mc, input);
 		if (ret)

base-commit: 31973b9a3c0189d1ba4dcebc0c0cf50df5940a52
-- 
2.55.0.windows.3

