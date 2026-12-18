Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609631;
	b=dpuZKXjj1aPv9hx55qCITKcb8FogmMFb4ymTcJbV7QJfu+fiAEIqzgEji1DuSqpZvhDs
	 VguvmfBOz7P8rxaz5AZjN76diNUOXQtx6EYV4CblOTDC4iHf1/c51NKjIKPhotgMD2rWL
	 D7FMy8b0ATgm2RL0jRGM7pbPavTpfxbyZsj6PF8whebPWuVVr7Ceo/VSgUhTUObsFGRhK
	 +BnlniE96De7UssY+1/PtIE/mZwvDAbINUZwMPoeoJ72iOvPA4K0rOh8UwGZ79v5EFl3V
	 yQDHf6LJlSt5Z5eKevE+MlRDrZNubs6Uhza5L8i8w7tZpakj6+9VFebPBk5stN38wHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
	b=pZgSRJiEpAAczrwLd+eB00z+mRsu8VoK42eantJDJrduCEOWE1g508gqV87YExw0UGdU
	 yLxAS7hCFuvM2lpr5xlPuNvH6DajEABQ3ZiJSm/n/CDr0GmajgMCtOIKeoaxiltQAcPlO
	 JvQzFB/6XUfLXE+OU9QbYzDAyX88XMcgw0iEt0Xgb0Sa0chI9rXLETIoO7davt3Z8c0Bk
	 k6MlUNw7XTavsSPUiHecuQj8ptj7ffLVtkKv9rsmCBAku/Ro1PMZ23d322F7gcsxTJfSQ
	 bJYS1Hrx15tWVqOr/t+/a4kM1b1p3lUrZOVVfOSaYf7RoktYxP+2yvoOZ/k0CTWhCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525D7606A337
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525D7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso961202a12.3
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609631; x=1798214431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=eCkUTwisjsVvswdNep6uTZsENZ2Zfgpee8T4K5VNO+Phgpv02txK1jz68Qhq2lWkz/
         xDPDaM9tmwbd8tKKbjEX1AtdXtDMYXbTeHy2WG/kujYslkwoc8TSf6hnTNj2xZ/lDdtf
         GNrkpZHnwZGTsGA2ijWI/cY1zB42fJpUxJ4fzIHKxezncFocry5fkowBZF2LTPiGg/r+
         Z3M5BZZSIITv/+JzRV6amvagte/tY2O/J6KY0YgfrRJai8Pc8m1t6mSN87O7jUu/wToB
         pdvRBqYxLDFhWG6NyBXfL3MC5Fk/pvnMwvvmt3zAuwaTmxhCZz7Z6tCwaI9BVvxN3C4t
         yM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609631; x=1798214431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=AKFnRuLGNCHkEZtkt32lkbfVWtn+odgLp5I3b1WASvkswKLH9Rq+l9Dj3+HBoXfDBp
         uV7zUixz0KBTq9XQ7m7AFzd/U4IDQdFGHreQ2VwJ2ZlM26FMpLf7/nUD/qLAAV1lCJMe
         iXyvekD+h0u9WwiQLTlt/3d3FunrAtnGRRNWzCSopsFGIDr8EwSIS90MtY7iB5eB3z36
         L50b2GciMGLGK5m3Wg8+gYmxIx6tCwN8hkrrP+nu+1DozVgrFPv/uD5deJCJkAmzvnhl
         zVYamImJWhba6deOvdBE43BNSSn6R+rO2jty8iPvxX/Q+H9yLXB/57Ksoh4RCcsFwtgn
         HKDA==
X-Forwarded-Encrypted: i=1; AL+hErFEWNeLdAICKwYjoMcDMUXhij4btTl8PLrUO7xoTAhgBZ7MwnbzRMYS9NLfFKFgjTotq280VMZFlHmT9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFh45Oxzh6r8sot6b9SHTVF+xCpwTRV6va3x3/d3pW5xg16pfPN
	47ejCG0x3ZAk01r9gquFwRNabP4IqxCoZt6tP4sx7esR6eBIfBacsnhL
X-Gm-Gg: AZFdTZcf/e4W7t8dgVkOZObA+p61r4aJnyVVAy+UXgWARofFId390h/dVeSyJpbPugb
	fODnttDFBpFU7qvwwpo/tmV5+Th3kqE+439h52abV30879aSMTGKgS5vHFu4dhB7SCsqEPmhPam
	jZSSc/f4qy7KbCHOto2A79VrnO5laNITmcX/RUgaQpIQPDASuWNYxYYyjhurk1dxe3YNpbsRB+c
	FBEqtG+SrYHXh3LZ4kfUHYGTkDuXT3LN87cKRadNgW9HQg3ksj38JJJ1AA32eMd2BTAdvBLumFx
	F8EDzvJq0xpBRC4ZZX1zbtRLiv+DtuMrZK74RPW2bVy1DkjK2Z6PDxgdZLB36nWU4CCWJrZoZjB
	rlFhc0OlgMVO4mXPechiru/StKMw0yexf6EFOKJOfkrAKorYyvQ24CbpIEg7kO2VV5J59b2ICea
	uiZiJgtrxBMpFJJJcr3bTpMdJ9j+dczUoLhMVvNegXpr/MI+LZLGWYCpExamuGa5yYN8P3XsMjN
	5o558FUs188F94wB8K3c9wnIbRrLOXG+wyB2fvrFG8+BhziWvv/oVdTa/J1OoPkMH69vah49cr2
	ABGoK0PNQA4gSPpvOuv4nxALPxSfiVv8KDaMb6y9y+0UKxIv3QSq3Mheb5AUpHnsZ4WjCAE9lqU
	VKFgY
X-Received: by 2002:a05:6a20:a105:b0:423:e406:8b1c with SMTP id adf61e73a8af0-429e97aa69dmr6186557637.18.1797609630164;
        Fri, 18 Dec 2026 08:00:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm1435654b3a.25.2026.12.18.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:00:29 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH v2] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Sat, 19 Dec 2026 00:00:16 +0800
Message-Id: <20261218160016.250254-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before wcd_mbhc_cancel_pending_work(), since
mbhc_plug_detect_fn() can schedule correct_plug_swch).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
v2:
- Rebase onto ASoC for-next (wcd_mbhc_cancel_pending_work() in
  wcd_mbhc_deinit()).

 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1..2235c13 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_mbhc_cancel_pending_work(mbhc);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1


