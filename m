Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900534;
	b=WOnrjNPOl+YeM73+6GouWYg2+kx2Qy8G2QpbarvPS26LA8J2GVzZPJrMMU47lOr1e45u
	 wwrjVXPPjvWX0EJTmr3ERfHTJvIDXWah3hEV0oyrk1n7XA6QgPINg7tIeyJLwNyuCyZrr
	 uJpIQ0CVEBexmc8ykbYeZHMpVdNdpl2tspmvw3Pk89qmP/U0a9i/t6YtGXv+QfgqkRwS5
	 jVnFgEeiQ6gu+qw1QXtCwP0F1ERB+JvzPXPmz55TBDGLUaJnw7Ax0JHIcO/mudxRt8/U9
	 OZBfAulpKssS+audghGHwywtBqwgnx38vtZMc5UmTH/9/qNe2v7ObeehDOVNpbGoLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tui/0Z7p1h/KG4oDCupAMqBkGViqg+VMyn7OrkQZVYc=;
	b=2+j08LAc/8/NliuDgzvRcOyFe+b5OaMmdCQCENBaHuvBKCT36Ucluzv5El8XwJ2aanV8
	 JptUnofdLRxQUsoUA+FyuTFiMiTa/QT7H3qX2KiCcV34wMjbp7ukWewxwM0iDzee0JT7w
	 L06ZtyCxdbgneIhQMTMgZ8ExiVRlHmaQAgrqwBwQfs/azEdPBpuFX34ELPJ7m+Y+zOmpB
	 aGbXcj0JvT5g1ONl0IEzd8L3DYR1lg0fdlYp4Fi1+0ILWnLbNOAepdpvOvChZV5rbSgH5
	 7BtLsLY29CeBh07S9FDrl0AsuEOTp/GrmBqGjiD2x5azcjW6dMvVwC0GlXeHs4TJzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3vAphDX;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3864606A31C
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 21:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3864606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3vAphDX
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso88355401fa.2
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 13:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795900532; x=1796505332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tui/0Z7p1h/KG4oDCupAMqBkGViqg+VMyn7OrkQZVYc=;
        b=V3vAphDX/PH6wgX2zi/cluLft+K9yaS38xUP8XiMTm596LDFAVdTFRfmVkzI+yV+oX
         wryAQZBAEd60GHg0O/wb+Wq/Q87Ca+1Oy0a7soQfDhZtiZxdK7ZIdRqpXgFOqUKvvewU
         4hQXA+S/tr0BSkOX/Xyd6XEV1JuedZmRTuQI1YFLAkTVBJgHfySk7tETK2BQ0nVJmA6O
         aLPlvYCsvgli5+CfxdlHiYbYGXhB5VEa8Mny7cSq1ycsYTAUwjBss5bsW5c42+VZiivw
         u4/Flxo/hMFX0bjEP/Q5JgHa3WclCfzpZ66yGktDJaQ5+W1O7bqgi1+3tzTW6iJW42sQ
         sAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900532; x=1796505332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tui/0Z7p1h/KG4oDCupAMqBkGViqg+VMyn7OrkQZVYc=;
        b=lVlVdN7YsLx0M2JTog0bajxuYaEFpsTu93xfbGDHM9FII59gb3xHjcpY+itM6+qIiZ
         h5LGar3RMjh/PXlpQhBE+YovvTQaep788/EQg1fHV/a7NZrFbCVMSzMbyNDlCpt5EjC/
         b87pC+FV+/5Ua5J+dKYRmjq4Ummo82BkPmsCvn/1I1iiVxH3f2yUb8aRveZdaJX62QSR
         35Yt0nSWOToKGfxAjR5jLfYUT6FRRZTpJc73sI8ScOVpEWjmGRnDmrYfARg1dsbUcyjj
         wmz5WMKeqvxZ65tQsnoKfbRJKRGQcp8elh+SGiI0VnnhR42+sq8aw/pUCjLeviPML1VE
         1x5Q==
X-Forwarded-Encrypted: i=1; AL+hErHd36fPAzE15TTNpKziB/N7QwRaM0Os2bdt3UHIJVwqPeztIi+LvPSxfpT9G481Xa8w3UiJ3Qt802hYag==@vger.kernel.org
X-Gm-Message-State: APuU4Z+j4ir+QfC/NG7T6+gR/+fNZjwYetjYO4I/AD9UizYhXb2vhrqL
	E+ncsM77gRbW5vhv1pr9Py338hVlmxQ1wWm/A+K9IIz06G5fKxn8YoCP
X-Gm-Gg: AZFdTZeCAW63aEBIFTpDDvHlSg54hsW7J5uKIpnyqyIFtnRkhbhmkUc7ewk4nu9n/Bo
	lx0vIJF25341mj41zDJyMmkdazmVKuJaTpaZQyFrvzs+Epw6vIlrXsq1oTDwmqBxei51YNNQHum
	DhAJwC7hb0Aoa+53Au2ntlJGdUA3gt5eSJSzfYyRaK3F+VTf4RWBD9yM5T6iXvVan7MLhrpA1WC
	CCzj7o2EBMQPsucQq90WcnD3S/NfWUCEWPbD6x+JOoBeMCIffY6ZiX4jCqyYS5QC7ZpLlXyPB+Z
	1IPXzf7Iddi2iIUUQRVv6Xus9KDFGQp/GLrA+pokX3a5vd8eqs1Z/y8CbLkc3JZB2YBEJMBAjiF
	FIUeDnwUyOOZRkxbTXnFqtrS7z/GPTe2u5Wi/IkyF5nl9hx0E2ptF7XflRge3vu2RuS2Hh8FQow
	zFFJZ2ytwziiUjR1P+lcHrwd7NAth/7ncQaP/mGUGpruq+WD5aeeYwMlZE8YAcgkifY6ENN1lUO
	77EOUUp3Bj+zQq4s+qlYPtKA691YA94yh87wUlQscKE+wWC1gJW9x9ltZM9QUfjfmNvI741GvF8
	kFYl1wtMVCwMPNytaK3ATZU0nssD+hr5zQ40wOwk4todeRs=
X-Received: by 2002:a05:6512:31cd:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c1bc7c9f8bmr8613387e87.26.1795900531551;
        Sat, 28 Nov 2026 13:15:31 -0800 (PST)
Received: from alexanders-laptop ([46.32.81.58])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd04451csm6908977e87.59.2026.11.28.13.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:15:31 -0800 (PST)
From: Alexander Selishchev <alexanderselishchev@gmail.com>
To: tiwai@suse.de
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	Alexander Selishchev <alexanderselishchev@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx
Date: Sun, 29 Nov 2026 00:14:55 +0300
Message-ID: <20261128211455.6085-1-alexanderselishchev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0087ur (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 5c3b383bb..f58cdfd04 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7837,6 +7837,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87b2, "HP Pavilion Gaming Laptop 15-ec1xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x87b7, "HP Laptop 14-fq0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87c9, "HP Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-- 
2.56.1

