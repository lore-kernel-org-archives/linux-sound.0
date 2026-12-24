Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156305;
	b=WyvHdTyKR8aXhPRqsk95OaNwKlzyu0XpVjEJw/40znBeGK0dZD5B31KEL9D/mhDYOVVt
	 ecRin546kl2m+kl6qRj3iOtPha5YrUP2aR/8woT7DJni6lmyoprAGkOGeN8tDDHU5/kon
	 k0RF/0tML9V2EdwMjhLCZMVppqk9gbFZc5RWenjwIxgNKF1juATUn/C6Qxt+l4dT65g6y
	 0IPpI01QSfW6/a+9PGFxOJ0l37hXCVoKjBTniE00ECGcN6SuBKNe/vKVv/DASASvLN8fk
	 eDjD4dfMRhM74ik9ZFj0drpRj5N3bhLe7lJ6qxe6b+n0R/lw+OimVliZtFiQj5s1I0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
	b=bgzC0jmSeO/ntDo/4G/St34tpeL6Ij8K4jFop1DuHsYiKa9FnXxRIVxBA/6LsnfC6oPO
	 SSVQgjesG2PrPKca/aHE5+YjO+2sN7SNgcOi45jQ2Vm3j0ErPv8YE1p0aaK5AIWE0K1VD
	 vxA6A9OZA0SfSUTdxG99CDYpN/AkOvZU5VTUjFW85MBCjPF0wiAjF/JbbuCSw1gCFdh3T
	 H2gKiCi0LgG0M2oxC8ZGYsm5qd7W8Tqz/IKRFHo4Mf09hKAbGwJ/XeT4tpYK4wMaANwLy
	 4xFWCswvYB3w93Tm6BWdrk8jqvme0W+P1ggQy43nmeHJEjlnnWw3EOUkzAAy/aBDmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxfbZBrL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98639606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98639606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxfbZBrL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso24424395e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 15:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156303; x=1798761103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
        b=lxfbZBrLwl6yuuL7kwDJnZyDo+rEv9TTXFJtjd8m876113v0egVvGCbOtwynJRPOt1
         U1YAyifiS/WP2T8n9BUeQ5vEV4Zn0PGT1oEsR4gK0VIH3jy6AQB8OdsvHpnT1QOqRbUt
         uS9RM4KQRb2vqfeuszcnNBObLwBFlAQ1MskOJtMzMR+BpYU/D3oOyT4Pu/WMvU6RRk6f
         x2f2qSmtmvUHOJBKeWZaNA5QQ1jRHz3HK59IAGH41MkpXBh0ubIIgmu0z36Zurm8CuQj
         BfQRSwv6o4HS+Xu7IoIF13wD6OQIHysIC0JY5dOAZx1lN7JuYM0mZhiNn73N8b4FL4By
         DggA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156303; x=1798761103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMD/+joQBA+rnNy8E8bJvaOgffWthE1Guv2oO9Ijskg=;
        b=08u9ZCxChqykoktx5VGFnuykCFUbUwhWMf5Kw2kw7Lj+wkHcXuJ3conBIOs+S66lYc
         PqEGwLUh96QgkYBq2Cejpso0tar4WGlupfbm+50lwwlv+7OMTzysesBI6AgrQhUcfP+8
         XtIEF29iZnchRd7mQHfYqda10lak64CHceu4nlDSzCKV3siKYzwCvQjaYZV3HBnY3ezQ
         OJVOzJB86oK1nBCchzT0K6g1djAUSVFTb6LcFv60g9TMKCaaJRasnX2T+Nj3oZmMTo3Q
         B2xS7Gz82XkBKxOe2CHN3ouFA0XJXtU67DB9pYLGRTIQ4+QHcA4jvNHK9krGT/Xdhfg+
         Bw6w==
X-Forwarded-Encrypted: i=1; AL+hErHdBUxe3wLUdoZlu1yj98foPwVbQ5qY/zq3wAIJozV3eITZVQUAWdydCEJMdRqcOrqGPmcsBRCtwDHwlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa5+uOr684gpEnBm8y1KCmtnOT+rFEMKiF8WRxqwEdvOCfIkjE
	zolHAYps/GXLysbUBv2BiQhVe08lauDhkABbBzsxCX+E4qHuKk6syIQ7
X-Gm-Gg: AZFdTZdkZRGePG/uwFn64BojcPx7KJPERIBsLJsozO/CSi049BnjMjqlfQ7AUlxcuEx
	xS65ZhdEPuNNmG7eTf86T8GIN2jDX0CJd9vH25Bl+ee/gKYkUvNdLkVBwoUGPL9NpEr9aIig9ex
	V5pLBIqNSz1rhNVhXnfbc905LsHvpP2/bhKUjdivG3+7BCR+fwkBGuY/BuUx2P6rgZgXSDHCbFr
	p1Gvsd1sxsy5Jf4q5s7ykw/xg14lQSyRnqb3i0ZSu1rIzHcDMVVCiyDhGC9hqTY+q8ho+w19Gki
	1KG/fCsgJxtJz/qpHSrCy/VH5uJMAGk+zrc8p4CKXCN1dkQlmoD6lLX3dRZYXNRz2Ue7ju5Elw5
	DM6QR1b2dEIDw3eWE1hcu5Rezrt/FuK4yLFcDyY//q8w5ELsf+tN2gMVHVllvZ7PY/3PXZheByo
	X4BG5XQw2rWM3oWePPATPMk/LYYiA3xqHwTAXZZym1fTOvBabiQecw/FAKwiML9ltaz0e7p8LQj
	VjfWS6cM/+IKGZVAQbe8pR5r7q0kvbv01mzWemdwFj+NWOuRWprH1z0mcRQglyj5MxI/s+0mlr8
	AhH6xFdYkdRT9sDZFRiyhomIHCXSLXZx6ZR4sVXb3T8GrXb8Lbp+x1Tg+3AvrkwTJNEXS7joXZs
	iDvtB29PzmXXWKuegVz4jQMdJNU+DQAZTnXAboHOxzdXczyUrLmJQNmOA
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr160818705e9.9.1798156302974;
        Thu, 24 Dec 2026 15:51:42 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:41 -0800 (PST)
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
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v6 02/10] ASoC: jack: Allow button release without changing power routes
Date: Fri, 25 Dec 2026 00:51:22 +0100
Message-ID: <20261224235131.607267-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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

A button held across suspend needs a release even if the machine
driver has already suspended the card. Reporting the full jack
state also runs board notifiers, which can power up the microphone
bias and synchronize DAPM again.

Allow a driver to clear its button bits under the jack lock and
report the resulting state to ALSA without repeating plug events.
Leave the normal jack reporting path unchanged.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  1 +
 sound/soc/soc-jack.c     | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a2..e0a49cab5461b 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -89,6 +89,7 @@ struct snd_soc_jack {
 
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask);
 int snd_soc_jack_add_pins(struct snd_soc_jack *jack, int count,
 			  struct snd_soc_jack_pin *pins);
 void snd_soc_jack_notifier_register(struct snd_soc_jack *jack,
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571a..ba3596af9d500 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -76,6 +76,30 @@ void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask)
 }
 EXPORT_SYMBOL_GPL(snd_soc_jack_report);
 
+/**
+ * snd_soc_jack_release_buttons - Release held buttons during suspend
+ * @jack: Jack whose button detection is stopping
+ * @mask: Button bits owned by the caller
+ *
+ * The card may already be suspended. Keep the jack and input state in
+ * sync without running machine notifiers or powering DAPM widgets.
+ */
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask)
+{
+	if (!jack || !jack->jack)
+		return;
+
+	mask &= SND_JACK_BTN_0 | SND_JACK_BTN_1 | SND_JACK_BTN_2 |
+		SND_JACK_BTN_3 | SND_JACK_BTN_4 | SND_JACK_BTN_5;
+
+	guard(mutex)(&jack->mutex);
+	if (jack->status & mask) {
+		jack->status &= ~mask;
+		snd_jack_report(jack->jack, jack->status);
+	}
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_release_buttons);
+
 /**
  * snd_soc_jack_add_zones - Associate voltage zones with jack
  *
