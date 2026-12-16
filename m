Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429929;
	b=Ing7jwIGaJymldd+DeHNd/402TBY+FN+FSsQDK+HO318FfR/H2XJYwPviV1fkM9FIQsX
	 puqATYDU7nnusQ9bG6/31MIcro0Y3UxmiawPHIIIxVIsvNOVbaylZvWwTqDI4/B8aHWQ6
	 pwtkIKIKfIRRltsZY4FaCK5o9e2CTFxHW8uyfYneDHkEZZHNmEEkDcX+Kj7Za9pWWpObJ
	 WcEOlGnFqWkGlQdf1eTLZ50W3e8NAbdHboNOa4TRcau5ckeJyt8P3zCXjdmHiURURM5iD
	 kkXDuS2+7ku5XpCg463YpGi9675N8gWRLCzf5X5Xuq3h+6U7scrWh61VNsb/fiCrg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
	b=mPh7X5Fms4BkTCcVjed0kSKkiG6CM/wbYsie+3HOkxQBhPq3xnadglFbsWXDrvBKOFVG
	 nhep9CrBKHqx//YBnW9qfNel4q68yrmdhziQOgYBCTTaLiABBq+x+B1nFRaYY/D1v3hfS
	 H0o1Lju7f6jrrtO2wr5pOnwx6+0kfxzEGRWDAV9mrPg0nrsdi+1GwEV4OupyI9KClwsNZ
	 87E4jIpAOVhXvFl4jh4Uy1y1loyFZmQWcwEj4Z1HdAvsPgXhAvJiuXFwIP20iFqJfaqwZ
	 tcKBz/MxAD3vUV0vrD4L3fbPbVIFfsGeQVBFy9C94/Osbq1qWprOEzocjQPwyhZbDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6C4tI8;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D6C606A32C
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6C4tI8
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7206decfbc3so341004eaf.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429928; x=1798034728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=VR6C4tI8taehfks3dYkAu6Z3Ow/0G20lZtWXEpek3F2Z9WwIDa6Z6SYclnVLhY+u25
         ExWfE1xr+EFbFnTV04MZNvjWyQSzHjAXHwdstmJaPpgPLHV37y/R8lIFWUWBAmGG2x4s
         epDkxQVbkwMmx2zgeER26eojgrE395OybQxU1JIU/jE1vMFtF+KUHanv7V64co9h/G6J
         YKb7E25wpWUhvLAKk/WZT2CxSZ5pTi6p/vPLdBEKU9An745WbyszRwRrYAO1oBH4zero
         JD/ZWrIHbO1pEVnEvCdHOMyG00SeN2d2SLpMeJ5kxKn3bLnVVj1VspWGeLmVKL7r+cpI
         EWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429928; x=1798034728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=1J9o8wUxh3mWtHa7jVNKjRxKCFOXpebsdIWLFtaYX0qhd2PSc26y4jPuz0zFq3zFxU
         f32cwWnsTvf4qYaJAtHXEodCg0NCQB9qoucv2eC3KI/zjEMWpszCtkUYd/LK93vflyV+
         Jbl+RShxrx+hul2khDuEfoR8Zik1+CE17vfLYbb/soOnKt53KKt471nEwoIdskIt8DBx
         Xt26mlp6U9C8On9Wuxa4w+/S1l3fXiL97S3VFr5sDN74x/5D5bZbPhBGVhf/FgfplObl
         KFOmn6j9ay+8QmeW4Sc8QUQfbX3zxlVfWERyC/FQU25okRkJ+xEejdRyX6NGWhVc12NO
         201g==
X-Forwarded-Encrypted: i=1; AL+hErGEr/wXWpk+gz8zenv8LwCS3zCPPKP/Tf9YkezfeebZqObLRCS7Xb29Z2gBm5ihkUgfNq2s49ni0txGow==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgGK2WIG9EqBikTMGYpBf2C0p2ihtJ+/NuUHxKNJOpcg68Qkad
	Jj63N/by94dSmD4PWerJ455LE7T3pQ1AYShK7kiYt0wCKSDA/lHrcGyw
X-Gm-Gg: AZFdTZf+LPPGWW4hxY3In3xedBi+QiKT3cxZhERum6o+Mv9aONDHsVyNOKKR2j0gC+g
	frcl6xvroGH5NJSikpdbgEAhyi8LztXs3VriO+T7B0dhmCQYkYdksrxUkjhia7rLZboZfmli6W/
	r6iMfTp4gAHK3XvLrtCdVnd3L2vxsIYR43oHPm38D3RikMVwfnbc9FCu6NWgfxsGyE8/v4vozhl
	OKbIKxTOGYzRwdlT2URRXrm6sXz7lrHE2Hna/b4pW2O3bMnxgkLk/AxuvxFdvLA000vslcDtOVR
	jxrPzp14aCknrAhRyH1F3LvbzP59HQdCF+ckiLEQlt11fJbDw1oDQ+gT1Sh2HJV7eyWR9TOQZba
	UggWyc34DVm0o1CbDlxzE6B4g33rsn2OV0wql9mteUVxsa9GHAevg99UcEi9I0XXeoO2sbZDvEK
	dFwc3gHkfigOby6IZ8Y69bhI0h9kgRQG2pP6S2/eWYJy9adcU8Oclb+CSImWkvvX8QJ0w9qCbCr
	vp6uYmTdNYLZrGhNBX5vWkSZYcRnvztpb2T7bQqQJW52nSG6iaVaxiOzW6vrpJ0IWzoGA0FSUIE
	b8K7NUyHs89df2BM65ijaY6LRvPVz+yh875LJ7rrwx1xNT9eW1IaIVWWHS1Rgpt6218=
X-Received: by 2002:a05:6820:f08e:b0:71a:e95a:34dd with SMTP id 006d021491bc7-71ff6f462e5mr1195350eaf.78.1797429927537;
        Wed, 16 Dec 2026 06:05:27 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:26 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 01/22] ALSA: mixer_evo: Remove double end marker device list
Date: Wed, 16 Dec 2026 08:04:48 -0600
Message-ID: <20261216140510.908450-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

