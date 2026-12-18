Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570155;
	b=cwbf0KD6XyRVmuNRYaZa20y/htxyEXrZshmPhSieWNXUQaAFG5Bai0k13lBzZUPPvnQT
	 nEBG0V0YLTBgfqd7afWwgOy2WgJeLTT3sdUyKQftY2THhu7+V6x+YvJN5RiWZL+s2WaWw
	 PDsZ3oaBMWzj7rjVOYItK86WMqH+dNZClgnthP2qvCzvSxc9j3fy4K25PSggvzKkj0dJK
	 c0zUcqh7fhNFaHan1S2Tw9DjfXR66bFkVYhnjEclzh+EkzJOk34P5qR0E2p8+hRgc82wA
	 lN2NE0xNieQ9B7NFmjKYVcYA3g+zoRPv8nQWybRQnRiMwSdXa8h9MP67P1zqXXSjVsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
	b=2i9q0BX/inEByTlEUL/Q8VrrSnmRWiPHHuDliFRcyq1uh9YAptXtpNySjTAx/pSRM5Eq
	 Gj1FY5GvH0ITJ9Eoo6ajqFYXJnUI3ZVSyIFsBJx7MrLKXNvz2WF1/DHsujaZ95S0gqoR5
	 uviZhd2DzkCAfQfXNVOfVs8jOCsGFbFaWglH0loZh2env7fAR7K4N1Pl+Al/P0hrWUeyl
	 xfPNj6acTPggaCvlac46TqvxHV870dr1lJQgkqrtco+4lgbBeyXziIe3ZkuyFNLcfa3d7
	 Nwd7rotSM6ldpS8wtwGqoY4kOMNUCdYJZvhor8Vya+8uXiYXEI9MtVyvJNRCzp1eKbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fT3Wsx/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0952606A33A
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 05:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0952606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fT3Wsx/e
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso804890a12.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 21:02:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797570154; cv=none;
        d=google.com; s=arc-20260327;
        b=L5kAL2LF10PnYNRCDbJbLG8VR0tuTmDNXpWXFM0xv4Cfj5vjR/2RQ0TObCgSuGwMu7
         4Ff9Vw196PbjA9C5IYDTfEpT9LItEoo1Uheg9ya78tgiTGue4OVOc1OGhIuiDVe1XoSE
         X5PtvNPF3mot6vYh2qCXWuumGJdVeoxQBi2TMDY+nxOYMjkTb9N2EpylMf226p5aBXLC
         QhVtjCxKKDjBVTD/RzgNiGnXPPVsqeaI7LY7xFVUR+KunrgfIY2d65VPJdsGHGHC8dYQ
         WrXFn0l4Nma8GL2ZQf8rEAD6Z5PHaEZqJrDXyw6vBcjXXfRsdFcRvVKLT2m5Niqvk2Cn
         pk+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        fh=qJipLTS0V0iPdQqvG5lr6qaa5BqV/DgyQvjUlOJbHK0=;
        b=HFxCsWa4bZeuTT88mtqLIsQB1R1wgleMi2isrSEvTXCrt1bN5osgynyxmyUNkgwH0B
         ZFIHzR5CpU6qsbbnszbfZ7dgwuqHH8qu9Ke9AxY/Czc1JeVlK4i/tQkjr8eWN2WUE1BT
         jXNMA2zBY9x4J5KCA0W1UyoV0X/sDp4xEojERkfLv5a1S+8JiFmzIgrZMTHcnWrMqjno
         BjHySaNP/rzt00q/YxAKPSh6fK9l1Un0kfhRlhy+v512p8J9hAcHjG+ri1IGPPh7UY4u
         x5JJEmCsoBHwNLQhNz6PQu905tx4rn3Pwx79oVymRMPC9EcQ9H2oelsH9T7Vd7cBWQZu
         muqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570154; x=1798174954; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        b=fT3Wsx/eM6fmGwCq5kg9fslLFWBwY/DKLVYx/qOecT9CTxV7zUDug73a3AmwWh7oF7
         U4XyRSOEJluL18iHObOw23DMbz4dbdrMo12q5r7E06LQhp/7P3jqEFYfFvi8SXOg+D9z
         V8PMFWO8scggVaaMReVpikJ1Rd0N9/pc1/K7H3L2zPzKVjJ9q1YIV3tqKltLI7I03/rW
         YXgxdgUDs/fXmONqz8wQlpuJKCHVX495u0OZroiEhpwg40aZaMy5ESorv0U8LTYh9l0p
         8GsOG5b1ehmfuweng7PLFuuu45az6OkE7/wN9R5RyuWe1vqTQAoJgXIqrqEsAAfWGYGA
         sQ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570154; x=1798174954;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ywCYwro7Jncz3U/bFNyoTHlsAKRpA0Cuufi0MTMfBDU=;
        b=dt3mmnlYPJRPvh5xd6U/1P0OMxVtivg6iGVLS4hIvJ/QTTI+nRWVTGwFJ2gP/SOZOi
         KKLrPXqqPqyP78Vtbvg6cIIbQEb4SWisi2vLzaJp53A7uD+566LGNTvFvW+JlCm+fXdY
         R3ivB3FHlsQAXAMVRVUS1Zyuj4nU93IJFlpLE61hr2QefIhpSUlMXwWWOd6iOrBh0JJL
         GHiHUQES0eyGL2ve7iSr0uzePKn45CqRpXbogXLmbLGii0l3a0dIpjvJm/cKSF3TrY4D
         6xaaTXDMz2m3hDQbvRjfMeXXuzNa8m+iwlxingEjDIkKfKXRR6SGYfEnI7XE5L2lHNDF
         YVKA==
X-Forwarded-Encrypted: i=1; AL+hErHixl5VzIpRJ67DYZIyzeCm3ijQaJ6NmBF3bRBLYtL9GwDzDy3vKio8dPU1pp45WVN58Y4nXb3USulmjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDICDl6NXkXpOU7CMH6eL9voyWdaNwU+P3ETwQpXZgJMaJrmN5
	2C0eCBktZ4npdMPnbg7p35WzTPrrCaE6aS5sKIpn0iwJQg0dQwP+VQlcy5w49ENfEJhMfFUcuBY
	KzOiHHUzrGQzEp4+i+U9GmUtTaX1Cyf0=
X-Gm-Gg: AZFdTZf3sNO9ymyPA3X9J05mYIeMqi7QGC4vqiuJRjuCmDSLgurOw85Ep51rRRhkV21
	pU1R1T4mxjQgkZDxHRQwWMbIvC46IwhqdxPiKuL1xNnPM9TIH6o56sKNdfjNN4uB26fQ8CFDPsX
	k7a+Jm/1leDBcmmmeEyghnl4Mz/d1ZMPXO1dMopXy6vkZ0xnj2R7Wa7ENQNWZwv8oOdzOHPZiUI
	KMtZ6xEBsrN5EWylO3NKtbEUoSZGhUC5Zm3OAfEmaQXqRmYPqxx0XlybadGi7ChMsf7ffccSJck
	vrSdEvpFTAFy171Fo/DyMIh3Tvx+BoCmOY+ewaIiXgQmRP2jXIoqo+NQr43g8sxTybPCAg30oYz
	Dt5LxY05Urjhz6YLHcOZSPm62xL256FEW5DXYI8esxN2Sw8G66py+s8AGImi40NHJEZidmUKcl/
	AczSdq0DqMvsc9RDkL+Ze73lEDuaImMPFrz5lz/xAfZvAd/PTGC25GcLBsaW6HJ/7EI8a3wQ==
X-Received: by 2002:a17:903:2f4e:b0:2ed:d1ff:fa8a with SMTP id
 d9443c01a7336-2f548b721cfmr36795845ad.36.1797570154059; Thu, 17 Dec 2026
 21:02:34 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217001049.1309-1-phucduc.bui@gmail.com> <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
In-Reply-To: <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 12:02:22 +0700
X-Gm-Features: Aa3M54olfhoE3-_9twy6yNU8mAeag5Egl5Dg__UkjoDrl_bv7qR7Hc02-3cTH3I
Message-ID: <CAABR9nFarajVgXG5sLp-EWCvWKteLtpjvbtXYUfERREcLBrffQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource handling
To: Mark Brown <broonie@kernel.org>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

>
> This doesn't apply against current code, please check and resend.

I fetched the latest code and found that this series is already
present in your for-next branch.

Thank you for applying the patches!

Best regards,
Phuc
