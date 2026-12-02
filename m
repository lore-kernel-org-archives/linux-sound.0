Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204504;
	b=5A0YNXiiZxAUmRxuKkgA093WsVLFso0B3qW+IjfBLLpdA5KLgqsN2bEFF7VjSgY2812e
	 Vj4xUw6hV09l9ztJ8dO2k/xv7vpO+a2xFngS7FqvRmHEJ1d4oP9nRlB0lsaPB6QsU4TEA
	 Ur8312lAG6Mij22aoeVyj56TQn6WWK5UOcfDyHKHqsnykm4cXdzjp4zODGWz2qlN6BpVo
	 /IMIZpYE84vf+9Tawb/W36vZN9rLu9o1rQOgoHl4NI4oPCg/UcvpXF3+Ftq9NtgJ8Sup0
	 0VEKR4lv/tPwipTY6+VD3CqblKdCseVn6HHBKXQPQW/wU3xc7r4CgBmp2thYml9zSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=;
	b=gb4+oJm4/0zR/a+X0hO4JNCe4Dv0zrdbeOfNVBLdDcjO3DzlPi0egVN0OPXhL/5cHLb+
	 Rnv+oV9Tw2VjTULh7j+BU0wrC7w3509YrU0B7jB3vNulJek98oGP6usbJYu/bMkcuG7LQ
	 8Q21K8K9mjF0v5tbCI/In+gRUwbLcuMLHjoAZMuhnRBJB42s5U9k5Sdu23Yudg/4bQOH7
	 pOh7P1/A6juAWqSBMlKick1r1chpMoimfYiW7C3NgIxxWwlAPC9buC6ClDCLdstGxrHpP
	 4mKAFESh3tGCajHe1tMe1a0/CVTEEKKSUTM1Fei54eaN9T94mjxnnyre7Kf+SWEtOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3t89ZzP;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34207606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34207606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3t89ZzP
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386cf1041cdso13619448eec.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204503; x=1796809303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=;
        b=I3t89ZzPQhQuJ6rUfRWHq6ns94/chq3vHhBjhfqZmQB8n5RSVvFItEr8qWj92WCgHN
         rOBba74yzi3N5qwovldThPwqazpsjljmRGXMs4/CqlKmzMm6Jh33nHyoR+Lm99LYStX7
         sBodP0hDDZYYli5V/fZDT1WI2BM6UD2JmvDuWoblYKuDZREOYOU2wJpHPn9q4fP8ZV8Y
         ju7Mx5/wBQKYO8Zh2AhPONQRPEJiSbMIHtmK5HnAT8sdALL4BUr4iajltjDofZ+wmzXd
         3Em5TbGu2a1J0mcjVspoaVywvmuNOefnLivHe2HO6vXSLTJ7LctJJc62HhCKWbbVB6CX
         Za/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204503; x=1796809303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=;
        b=MtE9FbIhnOzTDGdY8tulUMwaFnmEMz78C/+zHOIxZBc6GvNe+M+gxhPpnMNRMP/G3n
         R47zsVJk9mnaSBhLFomA5mnGoW4eqlq6MP8dMAwEOMIlCiHgLTQ7z3ZlLRyMQMevUjw8
         Mk+v7iNrp57CEL+UNbb2N7qBgBQy9/2O1C5zNck5Rx+U+B5ohLWazzUHPWcYBBhgxjtU
         si44179JQ2rOCaYfDNys6SgqMArsDCk2aP/oiORdONaDi656ZOrMFINcKatM+jeRhYDm
         0mGtbhnYA8Kbne+XzrKGnC6DKHWXa7yHMXH3JKmC+Xr4HmPfvH+8aVRcN6WLljTL/fG8
         HL0w==
X-Gm-Message-State: APuU4Z88t2lExl+jql/B9ffsStDSgKnuX2NgchnwcjqpnxEBMtjt+cLW
	u1nJB4ZwWqJJKrysy0WVq1camI4E+Dj6JCHyKRWZoVFmpo+eHYbIeefp
X-Gm-Gg: AZFdTZcWW0DID6wjcDXj22cPyIawoUhebNuVGkc7hdjJ3EyLd4CvxrMV9Y4HH0HFX9z
	mG3KtjpI8XwJynVSEOEEo7Sn306Xcs1FR5v0zPsFhP8QHD8VEOpOWfBU7SEFvrDYTMe+FZJTa3z
	G3ZVz2qQKE2yRv3rhLa11GjzvJJLJqFHRzyBfkfYQazeaETiQ1PkBz8LoWiJHbcBKAsBbtKPmzc
	8mwzyTOrTI3u/cSLcIfAIXNC1VuOh6dF8iZQVHZ3BjDkeyeUwah7dRmpQ5p9JBXh3+CgZ187Yyw
	5+6n5aZlbr3dHWsU8bY4bBU+EHIHmc+mc0Gyh35H80gKVtqpixdC7Q0u5R4Y2sXOiuIQOgFf1pe
	DG/LyX/I9kF20zycClVuH5z35TO2mYclqZpL1BX09ufdPbL6w8blKaciEx+WHVmPtHrgFcL9zQg
	f1lOh7AiNZM4NJX300QhSOvGaaw3gX+W08Kc0P0Pn6u2UrqKMOQw36yz6ZQg8tbk88c//lCPu7z
	qTJlVY5I1TFJ/0hCtmxNZWMwkiieJNxeuRJ7KXQ4gphHmwzNiooG3ajCyePL+eZL3JwoslenjeJ
	G9QG+n4ZOPfd74JGa0atoCpiaJOv+1NiB8zOOcpLPJ52g7SFb6qp
X-Received: by 2002:a05:693c:880e:20b0:386:b26b:d67a with SMTP id 5a478bee46e88-386b26be80fmr29655730eec.12.1796204503171;
        Wed, 02 Dec 2026 01:41:43 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm5003773eec.24.2026.12.02.01.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:41:42 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	cix-kernel-upstream@cixtech.com
Cc: linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 09:40:26 +0000
Message-ID: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The driver enables runtime PM before calling
pm_runtime_resume_and_get().

If cix_ipbloq_hda_init() or cix_ipbloq_hda_probe_codec()
fails, the runtime PM usage reference is not released.

Release the reference on these failure paths and disable
runtime PM before freeing the ALSA device and card.

Also disable runtime PM if pm_runtime_resume_and_get()
fails, as runtime PM was already enabled.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..d1cb9c01aa16 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -284,21 +284,25 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_put;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_put;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_put:
+	pm_runtime_put_sync(hda->dev);
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0

