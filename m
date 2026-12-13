Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138241;
	b=bYFZEbUtE2Z4MEOHHBDLrXMDlS6FLpU2V4bCuENdlFJEzs2QbUk7tWzWX8h7LLKQsr4d
	 0BKl1M2nJBI3uC/5g8h8VLeYVLyCjaj1kQiEk74N72zGD/NEVhtadHk8kB8v6aeUlTkPm
	 zzHqR39LWv5MFGcyfGpMrarmgkyXIAbWEiHhPGAO8AnmxTKsmGGpWbrGsWhtJeB6gRL+w
	 G9DaOk0uAPD3h7W9+ZSN57aqraZH76Ct7R6kewHKlk5z9EbxSAUfAaSOLmiiVKWKjRmii
	 EFcBJBxafnVtFgxk2A7SRMbOkqKejukNuZZySDG0F+dzk4DB64sTXTej0TfYeugmMuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
	b=VZBy+aVCiVrl44nEdCpq2cGhcjMmDDliEv9W0ufPQ7Gr/TPif5rSiY7GlhXcKfjQmmFZ
	 y+5P05GAsNN/VJ1L8xyGy3QtN59XV3r10UTH7yImqo2EV0MU22+NQvP/jnzqfcg+H9PF8
	 gLyhG74TuqsFZcGCkl29JxjzpoEnmCusqqoEQIm/kDyWbs/UhX+3NMFBjS66gmfL625+x
	 HHt0fl3MdncUyVzscun5rjUGWfHr8C+FR19PXok6IumM0Rv2Igf31qGrC5Mov1Rx4UFRT
	 0jvOw1tKQIOLvYXf8hc5DkDXrOoNOC0mSiPrjKqTZYvZLtF82c+YPh28nGfRzwikCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdXIqhbq;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAC3606A32F
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdXIqhbq
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-717080a2d50so3021538eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138240; x=1797743040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=AdXIqhbqWSraBFJ4yrJLXJNNFgqVCBgnZXBJ1Nt01VbCBqybHfcfJxKiSTaFaGp8o8
         JMNtkRsqaRwDOOlMSmPi7y2nRALchmEoRlGjY1DNuv/e1VCR7b77hx6aszaMo7cHieRR
         vjhGLR7B6N52PVHPXSdXJRaIsabqXsuyI1yFDIzs3LZjPOsfVAZsRy06MGHQrejOBpSt
         /WY8bKXSn1t2srhQGLLEYFsPawYFBcCp10QplMPJJDz8tVlzc1KAzVCLecMazF8HmLAm
         G/sxWO+4btFXrhlxlMmED8oEP8d98h3pfurfyngNd8eLzzN1+Xz2+QfOumLGzvH0cf0U
         PaFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138240; x=1797743040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=RbVYn+jpTy+fI4DPiLKpLx4l3goley6Cha8udCv9kKrkXamBkPodmsDhyAmGpfZk8R
         PEIEc+AS+CtH1Q+nCTZ65arqxpZ65+n0GEYFKBezWJqEKZbsVSnBLD3hNEi3poqA5iUv
         s7Y08/AWBXIcWmJxBo5wrACJsAjK8wTlU07j2AuMfhmROP4KHnNLUAwOb9oFqp/o982+
         V7UAzYsOafeqRE+6ioIAJShaHmxJb3tMFD7r1nbGinEmSODS9wgE7M8ZcbdPczEBI7be
         hT2IItaASTPLQ634QpmJYM0HDq1KY8gY44sXz/6OD1TMRBRmtopOryP5fZuZcIl6/DSU
         CbIA==
X-Forwarded-Encrypted: i=1; AL+hErEWhsts0tsY1Kb/JJbE56DKeYP9T77ZM2uMhAKg+zVYVB9UwVCDX1OpTbsbVZkzXqxoEeeG941n09o8jg==@vger.kernel.org
X-Gm-Message-State: APuU4Z96OA9EBHs0hiuDWV9vdB2NErdCH3sf5aFFR5XyooDMxjE5JIRo
	zPAnCdRDG2U1YUtzVR9T3MN9cQda8eqsuHYQasMk9RGxmkriV0g7e8Hp
X-Gm-Gg: AZFdTZf6CF1pIegncW4aUKDFuLaVL0GlNaNv/mCOZAb37kV1VRsW8eW7x4xmRbS7quX
	8GCvFUmNd6SETiRNbcaGTXmfXOys6Nh2k3rsqwCN6OwJlNTDXzuQYJrJVReZ6dH76oCSZqKAnwX
	UON7L6oc88bAenZFcxLdykcV+r2ZtlQLTnJIA1FBormNxbUXIg54nyLjZevuNKoctAtblZuMZW5
	6tj4beHgDgDIiRnrNvG5PUa8Ei8IYJC3/c0/1KibzqsTh+l5nndHu5YIATaUCXjF5CO73z0Ipa0
	AviJs4rvPD6Va1p51sBhM+mLYiD8mNI9b5aYft2MLEz1eFbG0Uqn6prR2XaDIdVj7YoBdSlcQkW
	susEd7iMrCXf4fkZuLhf/zEH1IKNX4K4CmgVhV60WSAA37F4ZbmbFQGoMkEUXpfQ5rlaQXImyk5
	5sP2v1jh/liUWrBAAAxBsntrg6NnEFiE3BBHNpvhLY8xKE7MVP/ri0xt7u1X5JLyP6i7HREifnk
	CW8LlUE85mLt0VlXiflO8SemesMRzdahMPXfwNLaA9mLUYbYgnNuFS07CK29z5dlX7cWx5lCzu5
	NEl3VRIjxF0j6/M1JdQKNeczQvD2lfjPF/S8/qfCCz7DhA==
X-Received: by 2002:a05:6820:8c5:b0:71b:cf57:2041 with SMTP id 006d021491bc7-71c62631efcmr2597414eaf.88.1797138239846;
        Sat, 12 Dec 2026 21:03:59 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:58 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 02/22] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Sat, 12 Dec 2026 23:03:14 -0600
Message-ID: <20261213050334.4145299-3-mrwillporter@gmail.com>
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

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

