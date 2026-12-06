Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575618;
	b=L21j3hiU4dxkM5RusJhFBBlw0kA2G3ELCW8/cnf0NJfKnAcfXVnNGZKb14Lg+tJV9ORP
	 2OacZdiqPA5T86kJtZG7vwrqT7v7cWgmZCIVjbOCrMTEn6Fzs+8YVYIZerkVcRTp/P/6A
	 dkD+20rmJo5Ud8F1ZmIJApDAFDVDYPHa1bKY3/3I/tAvagCYeRMsbRn+SJFFcHMQCHvuL
	 34HrN1b2iV5zqTqj+CCTM+W0+KFJKzgaZ/lE9PY+lHzeipTpVOCdh8ajJcO7iYHMw5LFy
	 y3SbTiks4UQmNeIziS98/+KVkCp/gCPKKDbPbs+n8rxSoQU4hGOuFR2aW2FdBUvA5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
	b=ByvO1Vae4OTVdysp6BSEuVJpI+Q7qv7LJL2eiiabBGYfogkooEqwkjuFFU8porJQoJEC
	 o7MFPW7liQZXD8Z/pOnFHdb5ITfhPSvirorwCYFG7e3yCMJtMpK0EVbAWyv1Tn4aVgTID
	 bFKsn7UC4deP5AyOIRVR+NhzhOFPVUZbdfjiaqK7ai9wqco2MC9WFi9Iua3VkJU7zwIfX
	 0pbBFXppwAr5yJ+qYox1AhIGaufz8jzSE4VYk+5YCs4jzJSepsbdBxR+C0ktIu9NhSm/g
	 qtbUNhP7UVFf18102xwUVAuqcCUwRnjM2vWFdd/gmeDl2GOXIUIDWWSkSvbHPafL7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+2+J5Gi;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6324D606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6324D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+2+J5Gi
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86408192288so881806a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575617; x=1797180417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=l+2+J5GixtTXJQ8czYz8lCP3kE4BGi3la8b4FwiDX0en4ZS3B2GARcgLn5NE6Rr9lr
         aVzKjWV5COCTabstAYx1T5Gog1KAPJM3G5jsD916SOxL94BQ+1zfTeV1KZuOBsVVELOz
         6PNpIxxz3ehY8Rons6wDUZcHrH/4C0jtKlfoogHWg5CyoDG0JamIk4N5YvOkdG5B/h1h
         GMLYVIi5XFAoL1FT3FQHbcxXIcSXCsX8//finxaNNwYiI8YY+MQ3M41fNl3FHierIZnb
         83NLAZ14oqoNwIZJP91Av8Gwv/hurhtKFtdXjUW8AOMG06uAJ9U51SCtp3Qc6or9sKTQ
         YV0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575617; x=1797180417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=OzX/QEP1TbHILqS3UTUf4suZR5RN5wBXtKkM4URMHaw3wH9vTw34gRqXvsYc6AsKTK
         I6dPC+rOyrxZPyOz+D2EBtUIP8eexyGR7VEIfcI/VkUQn9zLVr1bJIRpVKNOStlzw7oh
         s5M8e+vVfDWH4q+ykeDR5M+uOnoLHQ5OuUUTy8De7dRHJBQ0bSJcUGGuGv9ES0lwV/n0
         mvhPnaHUfEChAfXAfmyZv3VszVWNasvLgvi4XAGErDY3l8iq/9s6caYDl9n6Ril2Veyt
         0D8FQKww78MDnNajwX0QaoXiW0PKWq/tMaPx1Ko5IL9+KorhvowKERGglN6XqVuHSPTT
         p+Pw==
X-Forwarded-Encrypted: i=1; AL+hErH6dCTTh2CUQeYagA4UcxJwn9sclzN9uJGlDoR70BXZhC/nRZWdLHk80zi57FeYLLt4fruVOweD9OqnuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+67AcUJMu8I9h8h25YyrmcY3L9djKpUO2yWl3M0g+P/fzoVUHJ
	7ZMPPsWJKVR2ZUnQhrFrYCBjrzMfqn3gC4v1hicbQLwFsrDnI/KX+GDw
X-Gm-Gg: AZFdTZf/UxyHtqblpzOwh5GwT5Fb9kazSomfWoe+RtIUYfMwUBQw3YRp3XPNubigp6F
	wWo8ZniHUWiPkWHuuKma2Zh/7BRFoYw4Blq3XH362rCDGOeofHT7PKr2orqkJu6v5a4Xh7rSGIF
	4QLUPtUxzItoE75dRfQc/RGT6YWt9Hpa02BZ4y/pABfkhO97C/q+/YmsSCsDn2GTvet0Er1+Bvx
	74WJbFNIlaPRmt92Nv6D8hRBncEttF+vIbGS+259n1hxQrFg5eVklFGVQO0JLFI10NOSqscWaue
	2o+pY1vfcCPmc5fliWXYNnR1x7pL7/vzKK1i8kPoH6nc/0rM0a/AAVxD+pPuewRl69veU3f+RCN
	HLARD2jmtGz0Cd3goDe9dkMCdBOXTh6iVigSV3AVIQsDw60JX55j0dghKf89NH2drN0H2mu/s86
	dkW4WC8JkMg6GQhbV1dxJSYWp42kZsT+vg8Xd3tXTWWw2Ni49JHgPyBaLA/T76HuOiImM/jXTZo
	QsRor4J9NEZPdpY+sB/EIjjlVmpVLbqQ4Z2DaRrxzKQvJA1RkApM1Jt3LpCawLl9AwRek8mI+PS
	OVk+MUAj4WXz82/CyZbV0p7ExGypLeHsJ3OVZ3BYWfGtdQ==
X-Received: by 2002:a05:6830:2690:b0:863:ef90:21b4 with SMTP id 46e09a7af769-863f89d9aeamr5640510a34.14.1796575617412;
        Sun, 06 Dec 2026 08:46:57 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 13/21] ALSA: mixer_audient: Add readback-free parameter set
Date: Sun,  6 Dec 2026 10:45:57 -0600
Message-ID: <20261206164605.3509988-14-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

