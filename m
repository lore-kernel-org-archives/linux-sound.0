Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005893;
	b=RVUI2y3gBSFVjL24qkjbILaMj3Cr0fQQwz9bbARmJ6KI2PndWJSZ2Epe8Uc7Y1XFx2Uw
	 V1i4Lgr7PETqASDiIaiv52Zi1x+aULhgpBZLfRc1vldckKzRxinKTlONyAM9LN2xb/Obl
	 KVVebvmxOrUkADNr06Zij5T/6+IlhoQFp7HJqEMPpfhKQY0kNf+kxxqzk1rX9nZxIIgmd
	 1T8J7FivPH5fHojHdWbW6H6TgQtooppaRgPXtcXEe6S/Wfi2hX1qausCKRRLf2Wc5vrUE
	 z18DfNlZPnFpo2Rth32Wfw9GAABQwAarFqUrEDGhWW6renkTQA6+FvI1MgXV2yQdLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
	b=OjLTtkWADI4fy/CVfT7+6Gmyd5YDa/xrSqfgoBIJMIiTxvWMEwajbUWLtX8WUL/LkcsB
	 ScNINixsCXi0ToxAncSSwb3vXHETq36BoOYQBr10LxD5qbHPDMkOuUH8gkdn+ENPl1/dp
	 O6jF3Y1fXFJUMyzR/KrAzN1Z5LK+TYtqTBiUpr23iUGQTNne62iqT6DsQANV8ZABYFrAY
	 /q2N3fCANQkJm+wk9FG4pIa485g3XaHNZhrREdN5YCuzwuwtm3phOCs5hWl6c2Bll+IEc
	 aIJE/v5eZ6FxmVDoPK5JyGcMP6unXudzvfP1xUabLDGUwaQnR1/fnaq52zZyTHCboEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qh0oLaK4;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B20606A68A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B20606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qh0oLaK4
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86649c37069so1013860a34.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 22:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005892; x=1798610692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=Qh0oLaK4tt72qRhZef8BWPDDQWwWCWHktgGRgKwvMRuXGw6N4KoqD1PClijjyA6xrv
         Dw6Ac3+Pe1E/l+J7VEIY5hjRjdl9o0XdoRe3ZTyRx7M0yjHtTz4XQ0dM+AOFLQQ9/4Xb
         CRVEB3DeAlgjU5n3fXAhGcdS/FgWFmOPyrG6qGbs/rOI9smShIulqhNpQcCsi++kChz+
         7EF9tKIuGz/Ey26kfu9JNvrvfBhdEhFdoG+4+nlgeJjJNqqxLcdUY6IMusaYJpEc+NSD
         tFdNFQzUCSrcR035MHp3Rd4b0aczOGvOLO5VWd0kNaSmA7XyW1MUOCyv9tEZgX0w5WX4
         v83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005892; x=1798610692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=zeBXtbXTEralyWWyyQk/uiSTtHCZT3EY8VF97gtOIrzRqwdoo7avq3GAl71xOoe0Fk
         6E7md2nY9A7GKoYOFGheX4qfyXvBC3/mK0UyTVHZN5Hvaw7LPYc1LvgewHCqLn+2L5XD
         B0WzCvCZP9R5/djMjPxozOHsLhUnmZxMXyuiKdFSYE9YvdXH95BMw7VF0Ao+LBULGhLz
         +h0dbVBIaQg9DDkGWNmbXmhKkzLfP2wUOPNUUw4CkeAu4UK7TFYH6MNDynO9hTgwW66J
         FZ4TRTTKpzWw9fuVc/oMZ9Se0opn1A6nhPMGdoUJs1Z8kJgcBPC6UcOdJ+hxaWM/kjnP
         ws3g==
X-Forwarded-Encrypted: i=1; AL+hErEu/Tasy1RWu6s2OjAqO6SzDQsxUSBmxYl+7Qzu8tAUZa6+c2O9iYC9dehKabGD4HRna/Mp6hIBbogDUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFharcai0hzeyAB+ApSdrBeHy5ZKToHBummxPa7gvgGYXEu/fn9
	XyfHpa8VJXwISB4wEO+CLdnl28GDZakrBZH+r8DLyPDLrlq5NLAh+I/N
X-Gm-Gg: AZFdTZeao/hOtQCp/loW7fKLADKWjR58G0adGLVub+zdZCWHOAU9m+yZ2p4DxaISeWk
	EVyYZG9oqi73rD+Bcan43HwHAHg+3cc6ADsMwKegtNAA/eFaI7dKMc0tupEn/+3UUzHtnukzPm1
	C7gzLuhY83BhSuNQxL5F5wGzJvgLwb7qdkETig4M/9e1jF8c3KOxG4ed1S4XLY1lxEYqo4gu+NU
	B2uwZOcKJM0LVXhIERRRjnVN5IdcSoyzmVAKWzunbaolFpYCw8jFMI2zto4TB6zDliDS8Yw9pgd
	RRFvNrV8O+XXDAjQYPpSL4GBNEeQDfFjxrwbSFhjOQNK1xoQitB6PXSlY/DINCnwGDmvn5cfW2r
	HIQgVDxGyDK6pU4ltr1OKXcH/E1PpdoGcB4e0Putg9tlRUwKXfkw0b+X+F8rQw7BKrhHDavJEtL
	0MXCJjjV2rl5vn9p9bMN2vCSpm8JlTgnMVXgMRzxlWT+KnRyhrNqs/zamvqIAXgtCQNHDjiSujg
	Fc/uNI3+oUY/NA242P6F4wzhvxpi499ReeiGraa1MxX+3vwIq0EUp13Q4wOWMjAiX4t9Fpk5/fR
	/BIjyan8HUL/oUQ6T6XkEF8b5TDkBMQ092DKdciUvvQaxRJ6Oto6f5FwqfBRCkRSmX8xBNn3o6U
	wi8Eu6OCFvnWQ0ACbHagMgpVyUmfNfyTdiB5ExaP80c0oWAgnNB0DaooRK8pSKgdStsWb7K4ZwL
	5TrudM5h7eHqiN
X-Received: by 2002:a05:6808:6716:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5899b685016mr3831912b6e.2.1798005891925;
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/3] ALSA: hda: cix-ipbloq: Disable clocks when reset fails
Date: Wed, 23 Dec 2026 06:04:20 +0000
Message-ID: <20261223060443.2802765-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

Runtime resume enables the controller clocks before asserting and
deasserting reset. If either reset operation fails, the callback
returns with both clock references held.

Release the clocks on both reset failures.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index accab933f4b2..a57d80e03b5c 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -385,19 +385,23 @@ static int cix_ipbloq_hda_runtime_resume(struct device *dev)
 	rc = reset_control_assert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to assert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	rc = reset_control_deassert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to deassert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	if (chip && chip->running)
 		azx_init_chip(chip, 1);
 
 	return 0;
+
+out_disable_clocks:
+	clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	return rc;
 }
 
 static const struct dev_pm_ops cix_ipbloq_hda_pm = {
-- 
2.56.1

