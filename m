Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870417;
	b=dDY4WQsPJiB8UxhsZXmozExmyT/gNSigiPa+ZN6PWQzJssQ5k/oIsvLt23PBEq3OkWmI
	 S8bvqp0ZhOI+R8U8LdpLX/MJLxUtaBpJMiAvTkiUJfz+jyTlgKYTGc20mxgq7xBWDws2a
	 XKy0PwcFqlBv2vdtfU7tyio+fURsMfP9gIsFS3ngVGGpMu0fLRqVgC/3A4dVSt0CUSqHq
	 AbB/mEILc47mLr8xqLSR7CaKxq8MEqeyFdwO21tQ7BSqJiMYsg9hz8XLsm2TNb7gGZ34D
	 pglxT8w7WzS959BaGvH9Qt38JFGfGF7cE0p096iA+Gx6uSZy2orz5W31vJU2WZZ9SBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
	b=AMCIxmmM5Iw05tjZKcYQ29RClSK+Qbx1HRPaKSJkzHUaFLmhirQZDE273Oav/lvUT1Lz
	 oem/We7PFnfTgX9kqy7XLPiAWrPbRYbRXi5YqYJlMVwd3QDfIP/H4d3WHD/bBZaqpJPa8
	 78CbfgyDzhQTT0p+y/foWgZ2hvaR1Hxji8tB4CFWpIjrj6LKMAyiCVp55b2smpAtcuyuz
	 jEuG9qTCsdl/3NNmlyA1nfJou4oameAJV1Pyu6Fm16USyqV60B1+nG4PJaV8ztDE2w9r4
	 Qfrin/TdnIV4Zgi3jq+2K1M9eLU/eIAWaLOzUQs+B/pjwJ/9GItUmti2aWXft/Pya9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHYDdasl;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ECC606A333
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 16:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ECC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHYDdasl
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56026665960so61815161cf.2
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 08:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870416; x=1798475216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=NHYDdaslct0dXR+EoKEMtVHWsjE6KhfTnyZBBBwlZzPe3j24xkm4mXpQREAzHHx4tA
         +zQbn18qigrOvO0mlyRvG2bvZ6iFSWdghLyjlsbO9Tj9mFBsm5Js/3htneJQJyFG6NB9
         T3mnWkGGanAtRXkui4Lclp77nKTrHZVDnVZZvbWVhs/tPyctmZX8n8Q0CLzYQPrisVsi
         Nvbs/OQKe6ZAChHFNDKHrBap4f/Ck0cvl3F/6l41VV/dknSXNTDMoHLl9gH0ulyzxIi1
         8ZPqb4kmtmjws2VZ7J4sVRSH2hnVGvYUBYN2ot2cLdXHpxYQiKzL3+NSqZSCdh2YFGkM
         ZblQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870416; x=1798475216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=Z0yd2sI2TqK9960FsIheECTAV58uU2opFt4+dFQfbhEePMlCh0QLv6OBXwgfBtNtnM
         /m/mW+DjoLJcYOPeuebLar8qeGmTXV1N8+p3bf3wfI2OCOtlZV+bWY5Uh7FVhmMNR2gE
         jnqUTzylRTL17KwCN6RPBrHme/HYOg1Ma3i4V5bSlXLbtww6PXC/EEcpBnuRHhzHpDYj
         KKHDQXQzabMUg9liTDs8KhStoHlbBlXQ2uSnzz1FuJhJwINfowsoBvV0HUBtHy7s2u/9
         iilntWSpxelui4oNXxyhXT5sZ5tG+vWufO4vlvKgoEQQK+W2CiADInCCPDRk3jM2yGE6
         9avA==
X-Gm-Message-State: AB4q+uH/GNk+6JCDtYeKPO1ysvbrZOVrPt/37e1te+hL9mQgXL2VEWjX
	MatMAgAQbMpK7lpCbunmbBO0TbsT/S8KE6+YmjBbxxnxmFZdimzbWMpCy5zC/w==
X-Gm-Gg: AZFdTZc86DNgKX91kNjgaxAioWXsHfs3V/o3t5Q6DOGsoJcCUdbXy95hAdO2bDSi5B1
	l0pUQ4U88I49Edas+HznvfZ+t6AobimUy3icEUlb/mDCGwmHQlSCWh/bAFPoQUVtqL3wUTVgV8o
	NKu1NrsOB2fQXNClEhI7Im2UCFpZnYoA5OnfjtTumA1fqkoWQnqiS8n2eqJnLF5A1x86SYvYlrM
	vRPBFMAblrWnjMa5KPDPdenzFUTFCZ8OKb9q5EB1+AovTyc5zgIClldpNozeCJwKm05iKd+ktVk
	1q2MhSQSCvTYWIKqxM6DqnCNOkTGm1q/vd2OPWazu4uRGbX/gsKancVOU5n6KAzCaAsgifCnmO/
	zyD5qYX603Isry527nRnfGP3MmGyLoqLwZ1u8T4KLZNDu737rek1Z9OiVFpGD1sUiXm5CUbEede
	U0ydId9reAVpped/EITN5AWOtBsdzjG/7UfN6jwXkwsnN6UlE/KYCCzu2dJJLJK3D8dTTOYeoIp
	N1rZRyoFPkEYkZU0dSxndgAzLBxMtPh836uFYHMIDp2WZH1HuDGxnsx7aQO1m7wGlG9ILZyuknd
	zWCkTZQPCCslcUCFdodzGQFHkMIf47S2Q6CmNgbr4GXzlH+G4o7UHcg3s2DZF3ehIoHlA/3IIwp
	h6ZrrsJCkzcyubxZu3cwbLGGP5kx6IQ==
X-Received: by 2002:a05:622a:6fc9:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5606c458a9bmr106917321cf.27.1797870416281;
        Mon, 21 Dec 2026 08:26:56 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63c833sm68215891cf.4.2026.12.21.08.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:56 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH 0/3] ALSA: hda: Fix races on beep, connection list and card_list
Date: Mon, 21 Dec 2026 16:26:47 +0000
Message-ID: <20261221162652.14228-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
