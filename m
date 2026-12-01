Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149957;
	b=esDg8/k7WbA0a4dI8rpFqylUDxQhmOPyWT4jqpjX28wHZPO1l1es8viw7eSGde9Ty16r
	 4aYhMwLD7O5JNfpPqm+fdNmBNsid4GiKqlnm/1Z3fSkMlYGeXSff15wguVB4LTnHFixth
	 TVyiSVHmlke0a8YkAgS4wBrMAoyR/HpT8dzZgaejrasPQwwRVOtvtENns6/c7uQ5ZLNFY
	 1c6CMmfOcmotPyGNDL4Iuq2TYq77+OM6B5PXW59/uURf3bnXKPgjG6uSwbf/T18LCBF2U
	 AT2rZ0zEQKXvplVkc/xfSWSJxo6/qAJ/70sTOP4r5rU4+/Cze69vewP9AOu4LEy+deg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
	b=UwoTlkjvq/QP+ZIjimADBfhVxPIAq1pDvnYQdkPAbv089Gg2SKNNKVyjygdVmRyI33+W
	 Xg6UBnpwzHD4KJApZaLuDwcPiBhn2aOf3NwKpgx6pR+cPuAWDgHcITOK6mzPHFoYvHpHo
	 ynxJER/lsKozgLWXbIDeTd7XbnL0O7ZSXozdIYO+I/OUCiMjgOiZi5foahhJXwa7RYC6p
	 ISGjm6InlbDxWaRkW2sh8np2kExnQ0GY8kGN2Hwy22OXiVHuROOJQnIwMx2CoZBakGIKJ
	 5w3XNvzBrPQPzCJKMAESPfPp2MP4yo+XikbRLEAX9wjOuIOqFFX9VKlfa/V6e8AoPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqFFfPC8;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6A0606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 18:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqFFfPC8
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc81984fceso5024384137.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 10:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149956; x=1796754756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
        b=fqFFfPC8srDfkMa+ipXrz6Ovrgdlrc9+Jd02QEl2N7efIXdJBFHVD3cT8XdtFZnfV0
         P2E8FqRikBbN3XxL/zIskIJsenf7qVA3IRg98tNBHsUJGHFA0oYYTh6JyxbgS2i0/Rvm
         VBSPCXADlxtA+CZWzw0ng+VpNe4vnSAjMAzj7nxxWDI/td2UC390n5ziCVb7JU100Ikl
         aE+lrYbEM59AAzVfIUp1/5sZ3iiXv8S5RpcxdA79n07CSdW5vXJlNRbRfNbKzYELYG8g
         I4c4F3SBkFOKeWFQ489dZ9vVnUC7/+/U7bCB9dwRoshluigW52jmYzTF/+y5Bp63fG9w
         pfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149956; x=1796754756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
        b=byaodcCNCbN4U+2XnEEGToEE4QOL7UpJh86XBGUm1oU2JNIUnNXZqn131wZ5blX6H9
         SG4J+UlcopiPHSRKGXgCbfpruYug4LAbvxwHIyyWrzdOUYG7zldT2Iu8f21IVDapowRT
         4jdyt81L8ZR4Yb1hVAQFsZ1W9zWBie6D4e5v+7kfTXRcfy/9V8JLugJbTKPs9hd67Dkd
         xlYSCYz+x6MDOZcmMv1eA+liM9/7fEXJwQKRwFM/aF6X7aI5lkOA5NTxAYgzvGF5sjP8
         dkgg0+4SNGriPCf8HpeGP6pAFUtrkQhLLFrZqcAB6OgggfrzPNH26cngVVPZsWrwwXHb
         L8cQ==
X-Gm-Message-State: APuU4Z/kteggKvoFxNrDPIh+WhG0me2qryVDEjz+o5sYTtY2FZ0SgUF7
	eqQicU8Yiy3JWRcakeU6fEKynzgBhOz3UF7a2Gt0Fk3c4+3i1l1ApEN4
X-Gm-Gg: AZFdTZeneNIOZjTZfNLKtP6qdUkEt1gKWExBYyHRxZcAqu2FUSs8maSQhXDf0BLcLYz
	fqUDbojW1yJ8hYidKiR7NClzBT6exfTjdOz6s/MxOJTui9nt+5BTFQl164RJOmiIyzP8jT6ue4s
	wZHuhM4mRkHkp3eiBOJjRFZQR1rwtNhkx/efLN/JnOG0aFQsb8mSJX9RNCN7OQD7pzYvCaDO8z5
	7zPpQTvbQIGS9eY9pFEcFRY3XIpjYWQzP6LOkhJ4nLFncHg6zlndTde5+/pHKWFFWeO9drimsH3
	Mqs8ahYp7VUV6UCV/uiAdbCloAh7Jb/phhxZq3Gcr6FwKUxgbZzJcD7eE3q79oAo94Rxxyjf+P8
	5PbvUoZoWY4MhxnagEJB6oQNwTykW0dgOUgTnMdE2JcFB5OrtbDt9JaAbCnS38HFykUM9wInWrY
	ReRbs4lbvaNL/zD1ZgyoTeW0VyJwN7ZpTK6ZELP9CswohJv+b/B/1X8l3LvpEjACIryLQfe9kex
	rbeft9qG1F3qsET237QnMMAgfswzMHp9vHkz4x13LG5pBUL7URzFfFWZ1m2qPgQoQ5g4IsGgytA
	/F8oo9rqYnswc2Y9y1SJAXQW9T7nVHu3l0j+Kw==
X-Received: by 2002:a05:6102:374a:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7d7393a45bamr21522503137.7.1796149955627;
        Tue, 01 Dec 2026 10:32:35 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm38968958137.1.2026.12.01.10.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:32:35 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] ALSA: usb-audio: Fix Mic Capture Volume resolution for WebCamera 32e6:9221
Date: Tue,  1 Dec 2026 15:32:31 -0300
Message-ID: <20261201183231.34279-1-muniquefeitoz4@gmail.com>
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

The WebCamera (32e6:9221) reports Mic Capture Volume with range 0..6144
(0..24 dB) and resolution 1, triggering:

  Warning! Unlikely big volume step count (=6144), linear volume or
  wrong cval->res?
  [5] FU [Mic Capture Volume] ch = 1, val = 0/6144/1

Add QUIRK_FLAG_MIC_RES_384 for 0x32e6:0x9221 so the mixer uses a 384
resolution step (16 steps of 1.5 dB across 0..24 dB).

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 4ec1f2a0b359ad..03f32af1d697d6 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2827,6 +2827,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x32bb, 0x0004, /* HiBy FC4 */
 		   QUIRK_FLAG_DSD_RAW),
+	DEVICE_FLG(0x32e6, 0x9221, /* WebCamera */
+		   QUIRK_FLAG_MIC_RES_384),
 	DEVICE_FLG(0x3302, 0x17c2, /* TTGK Technology USB-C Audio */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x339b, 0x3a07, /* Synaptics HONOR USB-C HEADSET */
-- 
2.56.1

