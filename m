Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962326;
	b=V6shoAeIhjEWW8ISE69YKvZmCQ7j74Wv0icf9NrjWJ+BR4Vc0tbHCZ6IhZ6Q3Gy8Bdmh
	 wF9xoKa8dgVgFe2/b2IGBmbGz1sl0ZMhMPnhohjs0e31/x4xUwtg7PyeLfJTS9I2HYp3k
	 CVpbQ9LHUVNdtqNVHjPrpsdfWBxGRR+pCUXRXbP+rrJYz07tero/Nec2elJ0zPnGM1ZSb
	 9me8vOmSa0XE6d+9V9UH9+6/nn240qZVZSCdzSt3k5pX7RBloY2b3RqCvEBK+5ODlKQSi
	 RASSCoQFoOGHI5jgyvYvY/2SrhgX+6XqO4bLuqPOaMmVTXn+70VAbT5N5ZcLrEH9Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DnkyVAElvB7S8xXhzRzmcR9zKNPBCxUoPexfpn7jO/0=;
	b=g1eAzItWotDC8mifG69R5ckdR7Y3PwQKzFPLYmdA6eYYgIIWMtoKCelZDYaZLpJIFyI6
	 HEGEFnPUtzOEOFo9knylKPe+BfPbfQg2JDRPdb6GMXpDwHsRca2QIZuT6gOktEa3ggl5T
	 EnUXD8JRwtayQNMev9nNqFuvRkJWrhsGIhCJ7B/HHfk0vUn6rDqkaoppyBmKYsJKGy8g3
	 99he4kkyf94Ir0U6iOMwYKx+LM+bXpv6/4lIU7dGow1dJ4VzKV2+ZW3Qu1lyWezbtfCnC
	 C2u70ZmciwPkOAoDyVdn+RFYVoSDbv6mb/wUW5UGZ0WYpTJmyAiR+F62cblVO36LNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riXqkYNX;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D912F606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D912F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riXqkYNX
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so67061835e9.3
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 06:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962324; x=1796567124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DnkyVAElvB7S8xXhzRzmcR9zKNPBCxUoPexfpn7jO/0=;
        b=riXqkYNXRPxBnYa1DgTD55gBc66LFDHNOLCY/5bxyn+q44IWuEqvMevWLH00CqH6Pl
         CgehbPwePbQXblr5LhXhnpBpcYGXqZOuqqFsZsFc6jVgkmRdmY90pA8L5z0T7aTelywK
         ToqZcHezyzvBOJmbjJJb1Bh5T+F93UrBpq3vClJqtFwTshG4trwSZumamOZ+tpWstmEA
         cdnkucFP2zYKFQgUVQvm0+WMNYH9ICa1Ins0ioRdyXmNxI3KZeCs7al5ol8id0dH+Ugn
         9TiQw/dX39VVe1iai+3Sgk5gLVpP8GNaPi+K46uVtA/S4P8E+8UoMHBrB33GSkEAS935
         3dUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962324; x=1796567124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnkyVAElvB7S8xXhzRzmcR9zKNPBCxUoPexfpn7jO/0=;
        b=Zil7PBFpG9t1ZpB26UqYSOGz5sdBaJTqS+ew18sDEFtj7o4NTnm1bG3ZTER2HgQFXW
         4knDTe1R7U4ovpW4tlJJy07Agl3+vyeYrrwlamwk/gd9kGNO2/bjkWvNEUbJv1n/NCfr
         g0j2a39sS2hPPmcfKRBr+IQ9fsinmrgoWiBdauXIpuUqLUq6GESsQQX6MDKdw+OI4F69
         v4W8UwhwQlqe/0Rb2F0JR58XnpivLp8m7cNIZvvzG9g0eHMlF6nRi9+yQbtpLwCzoTpw
         x+ZZjRhkmoU4V/ZLSRirpKRMQAneVzv4XbAwWXIaKdDpRjYwP+YQbQclWKEqSAXQJg/k
         eAew==
X-Forwarded-Encrypted: i=1; AL+hErHP62yoOwu+qhID2WIMuU1u/arInWuRQjCMC9d3+s6eGDmy+r6bCpm4sqnTFxcW75mIRo0FyzqvkK9Etw==@vger.kernel.org
X-Gm-Message-State: APuU4Z89KfRAvojyF9Yj75cPhaE39ovHkLWFZ0NxWb4kgbzckH7Y+uQO
	ZQ6AqrYsCOEvmFIuLwtvk043MJ00wZR2dwe8uxSLkqauen3BGjXi2W7i
X-Gm-Gg: AZFdTZcp+u2vs0NV/fYycgU9m369P5VHQiZPmAxVWxSRs+0co1STf6ThdRWgYEWPKsP
	Ng4OJm0O3gsoxv1kzqhRcV5h+eoxNsWwCf/iR0y6t95ukgRSQURoNaYkVArZ1+0l18Ei+6++Aff
	F+7rmKSA5TLTbrszNKPGp5ZeTQ8g+W3xWJwUQKj6WCuF1gnb+IzkY3jHxcfahuygDJip/ZPVxiM
	ypOPahlF/qoinf1KPFPmeCsQKkX/OEputlyr0xVSuXTkL/6Rt79b+7izSfQC3oNQYbRdx7r7pdT
	Cjm2BKGbeTBYixoCkR0MxIaoBLeHsQPPbkWfkj7U/W8iTK4AM6nU2D74UelS419XR9P0h1J0rhg
	rMuwQF0nMP6x5nEH56MVcWfdtg+spEOSZe9aCYnNKWsHbOOTWWpTN580ltXRAwHcPGXrQJs1Rfr
	hdaCpNTJaadPL7GbRyPWron95dOJtPzLIGkEHNmliFiTQjPyB86FFIPAEf57XUuCIBAwNQstM8o
	W2RKntj6fi5Xhawk/t4HXNKI0GFRiB2pMbYK+DQfUW+txUuFVyqlw24phFgSbIzZaVLI7vWj+GR
	hf5Ry6sg7HKuibwF8nQa8plvcTyTr14Y6433A/OKLM9SNJ7gif8JJUXCzWAArXm6H9X7NdXILjj
	v7g==
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr599875565e9.10.1795962324182;
        Sun, 29 Nov 2026 06:25:24 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1539298575e9.4.2026.11.29.06.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:25:23 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: srini@kernel.org,
	broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	tyler.baker@oss.qualcomm.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: qcom: sc8280xp: recreate the headset jack on card rebind for WCD codecs
Date: Sun, 29 Nov 2026 16:25:12 +0200
Message-ID: <20261129142512.1727-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The headset jack is only created while jack_setup is false, and
sc8280xp_snd_exit() clears it only for the boards that set the jack up
on a codec link. On boards with a WCD codec it stays true, so after a
card rebind, for example after an ADSP restart, the jack is not created
again and the codec is given a jack that was already freed.

Clear it for the WCD boards too, like
commit 704251f9dad3 ("ASoC: qcom: x1e80100: recreate the headset jack on
card rebind") does for x1e80100.

Fixes: 295aeea6646a ("ASoC: qcom: add machine driver for sc8280xp")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
Tested on a OnePlus Pad 3 (SM8750, WCD939x; the board DT is not upstream
yet): unbind and bind one of the speaker amplifiers, so that the card is
unbound and bound again, three times:

                       jack controls after the rebind
  without the change   0/3
  with the change      3/3

With the change the speakers stay selected. Without it PipeWire switched
to the headphones profile. An ADSP restart behaves the same (5 restarts
with the change). I did not test with headphones plugged in after the
rebind.

The test kernels are v7.3-rc5 plus board patches, where the driver has
no per-DAI data, so only the wcd_jack path was run. The kernel with the
change also had other patches for ADSP restart. On next-20261127 I only
built the patch.

I used an AI assistant (Claude) to find the problem and write the patch.

 sound/soc/qcom/sc8280xp.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index ac4dfb2c2182..15252e800c53 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -523,11 +523,21 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	const struct sc8280xp_dai_data *dai_data;
 
-	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
-	if (dai_data && dai_data->jack_setup == SC8280XP_JACK_SETUP_CODEC) {
-		qcom_snd_headset_jack_cleanup(rtd);
-		data->jack_setup = false;
+	switch (cpu_dai->id) {
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+		return;
+	default:
+		break;
 	}
+
+	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
+	if (dai_data ? dai_data->jack_setup == SC8280XP_JACK_SETUP_NONE :
+		       !data->priv->wcd_jack)
+		return;
+
+	qcom_snd_headset_jack_cleanup(rtd);
+	data->jack_setup = false;
 }
 
 static const struct snd_soc_ops sc8280xp_be_ops = {
-- 
2.43.0

