Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031674;
	b=VIAu62Ow3cV16NZxDNqpr7RKiNgvG+10MQ51jzAeGgvV319vDrBSsnAPrZ/WadneZL4v
	 FbMg4mg21A6TPiWOe1fcV3aFN5+ZS+e/9pXJWZyo2E1z+qOkeSacw0OWXv5uVN4M6ZXe9
	 pqkj40GUZ87egjDJNPWg6+C+pHoyfJwN+QTK/QdBx53PzOC188AMqL6xg7VNYb9TSoaL8
	 1XINRhQUx2nd3AmflFEAh5DyyKWBfWoEhQ2zZFz7KNNIub7bjISIv43FJB/f0Luc/sE+J
	 X2Oyus7aTmssUZp+7St8aH9biHzfwHcT+BJyGLCMHV6t7zVevu0CBHTkCjTB5/XlTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QmLdNePH7cHAtUpQHTWDMhYgOJBIw/OhvgJN621+Gds=;
	b=r7ox1UUDCXhdLHFl5YnJJa37PFeCIyiKUqPxb+9Z6VZSayzY0seqBZcV+mOuJMqG1Ttf
	 iulvow6dywvocRnIA7Ee4gB4OSkrJJvnH/jWd4xxhjp/TePYHRSLrYenuF1j6WGzio8rV
	 VZOl4FQpWt3278JpKwPshPCQjazQmflLl0VxUUrWzqF9IOEzBkO2QGq08Gi0ip3NWu13o
	 QZ527cUZt4+4HmLFu1DE0ry6y72dotUp0ka9B00rvYFXWAsHgXIrfSpAqd0vTMkB+yevR
	 zFXBG8j5DrhV4fKTrx4HhsRkiZ0rCdEv3QOWBpgk9AOSMmppuF172NS1Ulu92ZZunfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpgxr8D0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382B3606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpgxr8D0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso13928415e9.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031672; x=1798636472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmLdNePH7cHAtUpQHTWDMhYgOJBIw/OhvgJN621+Gds=;
        b=Lpgxr8D0ls3kHT4LG8HBjOpYebM6Nrm8ERwc39XIaIanP0ZS4MRCbuLR63Yl78OBGb
         gM3J56Md1Wv/Gz4pzwv3inpbVj1mX/XNj2y1pg6AsS4nAxVVIMOGbmX0kSkaYH3qKORZ
         WYPKbB34My8q+RQ9t9ckTNVShOtQpsDpDXj3RLgfKovLIiZjYAAqEOU4Kla2YvSZ7RDO
         z0KYbTJaD7B+8o1H6yTrSvj+cVAf+fKVztw73jojjPHoW6gE4C9G98kQWIlFYuO/lhhj
         DdY2hAgWvMGQp+ZHSRL/6Gku6pcKVK4WJC32ncxgO0CXGgH9BraH6ypwycnv5rIKsdAL
         AQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031672; x=1798636472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmLdNePH7cHAtUpQHTWDMhYgOJBIw/OhvgJN621+Gds=;
        b=itObKXwQdgM7r5unZo9Yf1uu79IxkgVVqpeMp2YYx9ypGUswTTlcnVINo//Ik7teAI
         daZskqBK5Bjy6aIR2QuRyUyRCDNO+b8q160c3WQC4Hp/YxX0A2hQ5ZRe9K7NL5VHljNA
         u9u+G4395tSoc8Y34HRR9tnlYXnE2Pxiad1wV/YjmVuz+cyKkNkSIAmysp9NO7MwzIxU
         MW76o3E74iMeSE7zNxT+yhd4/0NI8te4VFwcB0kYxYYxnUP3ifpHfR2Xux5/U+5+3gic
         WpwvpQnPcPy5L1i1ddoUdFZLKI296RSpIVq//5uNAfynydRvbyoJp8M4qtdTXFwgDS+K
         IqPA==
X-Forwarded-Encrypted: i=1; AL+hErHjWeBu7H7ABFJ3/SNYsQb1VtZlLjkpI/8sJJY2PZsvBCmsypYz7YTkzTpzJI/Th2Hedk8pDQ35bUM+XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuEPqgOfnDH41pneNZH0rFmbG1gXOo7r7Qq7nB6iTMlGP4Ptac
	uDa8OvyME+ZnYYFsty0Eqsv8udnJU7T/hszIVlm5xwFSnDHLK3atvm9b
X-Gm-Gg: AZFdTZdE8RyjayWaeEbjqEV30uvIC5eO8EGxZNFsD87A4/EwAb0XTWZdpgAaq8gS1JR
	0SJIekSpm4ltMUa8MU1u3tYDlt+cifjdv72sbfXuJ/dFrZl9E1c9JH8QOqjzJMy9ByVOnEVv3+z
	CuPvlE5oQUH8S4A7rh/9w9MmayLgXTeuO6EbA5GBMIXYS60cz5urH0YEvjaKbSx/BEv5dqgwY3x
	MXMpuPrnOKIcdqo8O7HZ+usxpYZrAEicD+TGA/rxGlwf1bj+QOfJF+HW3no5u/3OFIiBNAEV52w
	TVm6RDHGfgD4LW9TgTPUS99VjJigqtLZA06jsNvZbZ9z7sY9epy5a4SHF0WGtnxQRO2qz/+yc8U
	rJTCYukClNvVXt4O4Ictq6YRErqI60hNxYZ9aOUnERuNxW0nGhr5Mt5LMKuWucRYn3krrBhPl0U
	1VEemaJ1ZePHXbIMLuSg3pWFfyDTICxQRx768pfnrIKpcz374sVN9pwBdiMO9xgcyX+Vh4/gU0i
	2xysEq47j9r/Qt/vYSl/PwlbAozDjzei+ouutfhnS/kqXUHaALIYkd8X3BtvOIdYkcgwQ8i69oy
	v2x+uTv7CZV777W5/6SFupmIoyORfhcT8cdn108y0kYaJVBhImTHJXOQlNgt6P0v6qxZUQ94CdA
	t+4lFLChm3XkvceKXes+VS/MdsDuRvzpEeaQ=
X-Received: by 2002:a05:600c:1989:b0:4bd:ca2d:63fe with SMTP id 5b1f17b1804b1-4bdcf8b782cmr97694445e9.7.1798031672464;
        Wed, 23 Dec 2026 05:14:32 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:32 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	oder_chiou@realtek.com,
	jekhor@gmail.com
Subject: [PATCH v2 4/5] ASoC: rt5677: Provide a bias path for headset buttons
Date: Wed, 23 Dec 2026 14:14:12 +0100
Message-ID: <20261223131413.3654591-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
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

A headset button ladder needs MICBIAS1 even when capture is idle.
Provide an optional path that a machine driver can register and
control with a jack pin.

A jack update can power the codec without a stream start. Run the
existing reference settling callback on the new endpoint as well
so this transition can leave fast charge mode.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 22 ++++++++++++++++++++++
 sound/soc/codecs/rt5677.h |  1 +
 2 files changed, 23 insertions(+)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c2..13bac9e1a 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -2750,6 +2750,28 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
+/* A jack-only power up does not run the stream POST widget. */
+int rt5677_add_headset_bias(struct snd_soc_component *component)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	static const struct snd_soc_dapm_widget widgets[] = {
+		SND_SOC_DAPM_SIGGEN("Headset Ladder"),
+		SND_SOC_DAPM_LINE("Headset Buttons", rt5677_vref_event),
+	};
+	static const struct snd_soc_dapm_route routes[] = {
+		{ "Headset Buttons", NULL, "Headset Ladder" },
+		{ "Headset Buttons", NULL, "MICBIAS1" },
+	};
+	int ret;
+
+	ret = snd_soc_dapm_new_controls(dapm, widgets, ARRAY_SIZE(widgets));
+	if (ret)
+		return ret;
+
+	return snd_soc_dapm_add_routes(dapm, routes, ARRAY_SIZE(routes));
+}
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
+
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
 {
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453..a62c2fb12 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1804,6 +1804,7 @@ struct rt5677_priv {
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
 };
 
+int rt5677_add_headset_bias(struct snd_soc_component *component);
 int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
 		unsigned int filter_mask, unsigned int clk_src);
 
