Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997835;
	b=anxWS+IDTByI3CR8HFDVAqNG4cNSfX4VM57vPeSDV7iXyI8rvGQHskmwnPKlOTjEIB5v
	 v8CG3FIB3vT2IL8iY7UonIdCuDDDSHzzAzaLTTcUpprdsmah6vMh+aGj27QTWMZ+2sLgC
	 qaPVf/4Ikl7NzTu5Xz2ys9d7YiFZM7e69eZ9izIBx6Zav8Lu7jTHWKQlCOg1srFhBRRNu
	 UuuTvYqqY+yAFB0JeJ91W92mazmzcHvgTpUGp/KEX+vFvctWi7W+Q+iXG3oByXK9m8tUQ
	 9PiCAhJjHz0MjjmQWAXYodoqAF9mkk+sP+via+zpHBFsfUdB5pr3JvOMyWinXoTX5cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
	b=QLZsovzocou8IR0aTgn9vYbIRCSirJqQYxm1ejvPgGnDCJj2YFsZoF2E7vXaWT4wvA6Z
	 bj8xsPXJu5/JjNxU8UMiFEGwUpp6QXAva/Jeja7GzFwcotX9T3nQo845KhuuY8iFryHeQ
	 MGvG5PIuUpdKY7qAkuMY+LjatsUsp+cA+Z50a86ATI3BLY8gU5KIXyOgMP+9WN2N+Pqm3
	 wdEYa7sVXIlaKaXgmgkAyd5JBZTi6y51EdvIbCTt46KnJbtQDhpRLzx8q73+uPjNiA7EP
	 Tm6Aqw+vO4J143/QDnzQZGFRGPdlDYqag6mQjeRsWDHTpdxGKzsK2Jn6sgEcuqOySdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQuXwSVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6C5606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6C5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQuXwSVN
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so94257741fa.3
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 16:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795997833; cv=none;
        d=google.com; s=arc-20260327;
        b=CfoePwpI+w2y+axtIrSO3x+gAlK9ZHOVJeR5q0iExqqlCvbqq9mHwCm5Uz+XC3lVLJ
         DuYt8ArR/qHiDUGULcdq3r06XCNdTLIGk8H+0kdcDzi2ofXNkU8iHg3jPEIAiO9j4H5J
         TkzFHDU1F2FcWES6wycZhwMPLnQC+isnuykVVQqRLveXGIP7k6JJ4XiIJL9IHrV1/oyd
         Mxkv5qsgTV4YY6dYaf/NrZVTL95ZQXXp2IHnXBxHtDYFrMcuQEcbUPcmY8/dqn1ycDXM
         tnXMiRewpmcRlY9h7dEVhY1rL/hEbetalF8S2B8XJt5F/+NHUt5q+qHj+c8mw0vCIj/L
         INyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        fh=x6lP5NslLx3qbKN0hYDiBo84LO71B4LdgJ4VpIhcwe8=;
        b=V6t92l19hSpmAh+hq30H2nMUxRTVWEGBN0ml5dJLFs7mb1a3PVnHtplKjCKlfYsJzs
         VeYF5oV/BIikRLkKMwFVrDFYurymOo5aqYI7pVNgQt1dh5lR/BYjWegIkVYbgVWB9OoF
         OMp9+iIfQZeSg8MwnHXe1KOXwb4wR7sfYvdDUJ2z15nc6OBYC58cU/4DBywQ5LaK+uOf
         H4bFNzVYBWhkUCV494HKwp27gOSUhjZrVYe9aMCJNotak1ES/TDEDQwpAm2SmYfV5FwV
         1Dxfl7lX5WmTykaJocqTUb/H/91EjqslI9HSFXt/tthejD4VE8fW6JH4iU7LwKmdc4rR
         ywvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795997833; x=1796602633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        b=sQuXwSVNG0IyUs4Q/TD9p9pM6cljSdHA5ztvFUJnk+MhdQayEPJN0CIx75TEyJyvmx
         d2p0nzOEEcWdsFnNro7/SyLcIdP9n7UT/iJz8o9dSlclPpS/5J/UOsWtLN74nMlMuAhd
         XQhmsD1ciWvUaoT6WIR8/aH9R6ootjAdNLGae/zWln6Kjrz1maQZoen1tSGzlJfchpiO
         fv0CyyOgdXY3L386SagJOv0WfzpBdZsIX0sOE732zRU31d4O0nWktBccRRrywjj/gE1d
         iEUGtdfgGOBhSqUbmYJQ60uCAfAw0+/y2aeCduPdofr+LnntlWPQ6jq8CjBQVRPbEiYo
         +JJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795997833; x=1796602633;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        b=zrXxBttCbN78T2Ym1Jw9qc4eHA9UoJiqI0vYPg/mX+4gzqOcKVUvqtgNo1GUUhfKQf
         rXQa3R/ZYPl5JO/NsNr+ckUn5TX/gVdVu1ZYSjeO9ASAmM+Xb4Kz81uK0PAZZkZqJHTE
         Ep5r/iHcoxEurj+eZNiqa1YPzWV7DY8+KLr76Cvvm6bKDQXtm4X6M5T/IVxs4okISJ+Q
         N18vNPCLyWmSFs8QKw+ihi+l6anf+wyJrVHUOIVH9pzeI48QNTWyigqbbblUeL8XNfnr
         UyxTy7AsTH4vCZqnYG/S+3QQAU3JOUJrmwpAzQXq39nI9+cX/ydM/iVKoPVHcurKiv24
         gdUQ==
X-Forwarded-Encrypted: i=1; AL+hErE5GBbCd1r99yHmyeeIsxIvKU8N4MFDZh/IgezCTSm21JqQQXbvaeSVHLam46HYtc+zeHB2OIJPkAfN6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/GvAQ+38AopbXhnYCbqaXBFZ/FQNiPAJ3UeeQnI7Wy3aQMa3Xe
	Ee/gH9skt7rtf/QHwGXxg6rp3CQwEy1pbMVysQG2+zkiDOSElmlFBvb2o9sn8JJIaTuUn2PAnAp
	l1cDcMH8yCGO4TDb0kqWtVtrFPzZPxjs=
X-Gm-Gg: AZFdTZd7WNSSpstMt/WWum/8fV+aJLP3uwo7SRhImrcSmVmhfGLBmaDFXCk3tnwRtJI
	75FxRnADWgmGaf7Hf6Yx89UU3W5kCfPbM1vDGYfh7uwzPYz0Vp52HKuk1wmE1m5YmRkaWIURsxi
	72yOMjoiH0vX8PZaP8o53oL4yA6TcaVcQpXfxtUvs4kY9Mj5mvF/7o53M2ykFs91keuPpFbGrMx
	ImgyK7PAZeiVWkkZKpHmKWhbp5XWDmPD8GpEOZZweSjhcKQq58pcow/BP7L51fUW7jnbK3FnPI8
	g+zLJIn1p5yawH979rYRUspv2vC//l6vxF0wiNwMOkWVfyVkWiHipUo/AkbjU3WP0fF5UP+Oci/
	x+c9E2yiPDMmywnxX96zYRrH5jL6ogcEX9o0v+a91l+W6tpCAoJF2CPg/lP8XXlWzkVfqeBqoOU
	kHRvSWokI9PKS2BVLMBdOkwJVQwFyOKCdZ+A==
X-Received: by 2002:a05:6512:3d8a:b0:5c3:24fe:2e27 with SMTP id
 2adb3069b0e04-5c324fe2f2fmr4548650e87.50.1795997832852; Sun, 29 Nov 2026
 16:17:12 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 19:17:11 -0500
From: prashant.aithal@gmail.com
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 19:17:11 -0500
X-Gm-Features: Aa3M54re4DnC4zkva_5xnFZv211aRCW0HA83vfJLFbdOXZ6hn8svkehuM7wo_y8
Message-ID: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
Subject: [PATCH] Documentation: sound: fix "binded" typo in utimers.rst
To: tiwai@suse.com, perex@perex.cz
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	ivan.orlov0322@gmail.com, linux-sound@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The past tense of "bind" is "bound". Fix the typo in the
userspace-driven timers documentation.

Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
---
 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3..c9280e972 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the
timer would be:

     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.43.0
