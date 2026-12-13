Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138238;
	b=Rfqk4yrrINBEQsIGFPTfaRCLhfxPXLgiuwAeNU3XHRg09DvC7BG7H8t3wnLq0pIQR4GI
	 HJabc0FmqnyPn/CphFBhJw9bFzIq9dYE6ZJMh49wZnVNKrGdJVRCkWA9fy4L+KPUAGG7i
	 mS+Tt2cltXSdIGALS4o2fRGbdLHdCwYC7a4N6lMkGwcBEq+VERHNPQPg8CcA9yLIGbuaL
	 mPR4qSwZN9MSyPVUiB7eH8ZO78nUPZ1MTnVsK3juGxM6E5bVxmgMYtkAFIPNsmGyHFU/0
	 u1OTxxKEvY1OAValetirCeYXjCPCsLLYosGjA6VEt4Qc+RNQfc9dSOUsr0obrA4iT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
	b=JLgF9545HJR7+TURlJDkd/6KVCNIpNjor4h9bMjAmwwxZ1pe3Yq4eXxMdyHxFGTWj4Ju
	 IwYRmAdzQfInSDhIafGOQnZfHwyhOYqwj/McsHINJKNCTDSugXWwxJJmClciqvVDOLrSC
	 lAJ3lqPEFhgQ1nb26CfqcuoDF6yJ+twtYu6URmhJ41xQjBbjiJU3oIJOKR+YHABlxAepY
	 KXDydoh72nAcKlMQwM5krM9JDxsIjiCTNJXm/ZVdd0QWwmcgbggqKb8sXyCRqMac6G25V
	 sqenZaT56uqTMPDvUCsJpzA/NmWlU+jsYpn5bJl+U/ti3rDiWFx2r1oHYa23jL1L16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZKm8dQy;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FFE606A32E
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FFE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZKm8dQy
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71c451c1efeso1688248eaf.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138237; x=1797743037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=zZKm8dQyqfeNd2dpSVy5EZuVMBgmtHXyvmefs4fAGYgS2LYDJ0Fs6Fu3fKMe4O3VIh
         TG0A+wYTr5mKSYU2VJyFaaQKc1GB+SMuuPuqrze0dZWWjVB4Zd/ZkuyIdAjDUC4rbtFG
         sRW0nPe5z7cbS38dan5aG+hgBDjM80uqzOID/JtMC0iCmVok6ICGYSvfNhJE6xPctn8Q
         rJa6B867/ej2kzlNp0AgM6Q7yqDb2iJSBlXUzMcnY1qH7McbM1m3lA3UFN8DMRJzo9uJ
         JXk6F6Zmm8ZGTbeR9l1mB2CDPT71QV+2Dr4NoJi7Pbj/J+HhLWDGybE7ClN96EH5+BJB
         QBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138237; x=1797743037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=ywbNH1f0WtVTabC6kJed94Fd3O1xx/yO5BFv0URzeFGco9RG8uHg5tvfj/5xq1qpc8
         nzskMOoz15r4qZViK8V8oHosFj+VRj2KKVK8jfMdGUltuBOr14ws5Scvc1R7rvzkrtA8
         okWZc4i2NkgboFsq4P3NGbWOqKvo9FZ8iK5APLEsiC634MUoWfCqqb0+lUyWDZ4mzPnK
         L3boL2Cq6T9VWA8jDX5amxLjz4qWKUh3rw8KyE1R6HE56rhl5yV5pQgTCHYr+cQMb1r3
         ot+Te65dj/eFTtFwFYTWbrieyisl1S+Au4gOlKTnwBumtXkydvAqMqJkUvWU6YuqFjAs
         Zo4Q==
X-Forwarded-Encrypted: i=1; AL+hErH4QDkJKQXyclnnuMbnpfICKfoeLstiUAHFc5pFkvI5pVs/vNGOI9bnLe1Z2Uv+9a9mcx+MxCjsjQyQpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/T8k+CB7u62q9qcoL57iIZgKKQlfPAaUX96L7fp6Cxghy3CVa
	hN/HQoyQgZBknSC7wABI9eaE1sDfFYIku2Czyy+IIOtMXxj9c7M+Pnla
X-Gm-Gg: AZFdTZf0yDhtFmeZWDYRMdLJ4DOpQ+86xJTFO8rPZDnikpM4CwryuQP/auwtHu8x+Bo
	bcxfAbtqAUSVugewyjkOudmyfC7PiGkPOD75kXAm0j7EA7RPt1qwYbXCgWJJaiN1XxYZ2GXXiA5
	29UHJ+TnYLnbzyasNGqf5pzI/OZKRfpnzfybCOHGMxGgc2gc5LwEGtEHLPjZ0KNW4l4C62lDjsi
	7uz1hetaQfgrpt7soGaCRBQisvfy+eo0h4a7id1ZEh1BhC1+cegPTsBPMR/yZ5g4DMymvTwPhDe
	NKHQO34AoQ862XDDRuC9aQXFkRNh4+Dt0gjACjyS16r93i6LJ+h0zfhIshkUwuHmN90JO0TCreT
	KkNAayDtTPE2OqZQ3Tj1RUw3bxARcykF1U5jBmVRzTlopIETGbj40EgcD4ncYgb6owBS8iVhPyC
	IxnIFJGGlXFFfgFGhPG06rdOKDt5R/sa0wlVnXVs6eB1Wdg0UoWqrq/6IoVKMNInufAhc4wK4h3
	VF+ys1siQkg0tSWkou5/h+8Fx+1hI3upkdqLr5POcRt6/xGUopTKgZcKwK3MavG1nKqwpMVnArr
	tk2vYuk96/Cq2tPToPOZ25c39A/BkIU5/e3mv/NJP7l+IA==
X-Received: by 2002:a05:6820:1693:b0:700:371e:ee02 with SMTP id 006d021491bc7-71c623c1e64mr3023459eaf.53.1797138236946;
        Sat, 12 Dec 2026 21:03:56 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 01/22] ALSA: mixer_evo: Remove double end marker device list
Date: Sat, 12 Dec 2026 23:03:13 -0600
Message-ID: <20261213050334.4145299-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index c327b82c8d2d6..26846108a3e1a 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -196,10 +196,6 @@ static const struct evo_devinfo {
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = evo4_controls,
 	},
-	{
-		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
-		.controls = NULL,
-	},
 	{ 0 } /* sentinel */
 };
 
-- 
2.47.3

