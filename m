Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798521686;
	b=p6VaZtrr65NZfXHpV8+3D1EOpaBquI2fJlPUxlTWLtUn1Z7qrsNZVbb85kw9/7A+0CMH
	 1bnGkRD1rpuTmKR7DotVLkJr+OaBLhdPYGupA/cr7CBykKzT8n7JFYztDG750/lDSDOgK
	 XKprCwZALppe6sdQ7H3QIpv5VdpN/bo1aq3FFKzeDvqsDzdBm1nirG0xaNHb/Ye+2koGq
	 xTRlIgYkXmHDojRAGMlkDPjY0/wsEJ3Euj5ESmpAxjBAU4AZbKZgQsyxwrbpTAGIyty9T
	 yAhyWxXeE54qgdpgWibEUPfrPUwsoJPdytapzG6u6j8Oc6sCP8lqfu8rBEj7HPAWP+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
	b=ueN91iItwuCREQqfok3kiyBBgAB5uoBt1YLm9cpNkZawQKEKh9ki7WTKg1BH3pV3ZE6z
	 cYRsOh3oqRjqvTtMaNO5aoR4aSyHFZvqX6KZNhFyn5ZlsQ2A+pRgm7j0d+r0JPmIMLGjp
	 S7Cw07wS2dGBlGkQwaMGZTmRVG6XOSca+L363wMHn/jPb8q0CgZ6OGpgqNYaSgKAOz//B
	 ZSuOGPjoo0FevfJaBy3LibN8ne2h3xNkUq7aAGmIrvAO9HZx/zx1TT9gjHDcpulBL2qkP
	 0UaF42lVBlyJsEn5xgETxqM/8TpwBGlvmiXcpDUoL/MsLcjO3vHI4I81M5/I2H+h2TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdLyCPs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AD2606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdLyCPs7
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so30531135ad.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 21:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798521686; cv=none;
        d=google.com; s=arc-20260327;
        b=M7I2iKqZNYijInG3JmCt1hoNGdb8smHDEAm3hdzURzVKyXcC8B70aDcAOlNYVHayPd
         6bDWrUKisuefXQkynXFuFYDEHYf7EHBeQMbCIHAEMOLCyFKgazr2UeOKmCOGm29bSI2o
         AL7prMg9N9Nk76exzH7r/fCmV/asPv7UG/0fUPKypolsp8a8l+Ojy8nF6UgD6y6N+V4n
         sliAANXGkli/2ebA4TiECgKOtVFJLyix9SdmyPY3F4aqLnkfAZXhdGItsTk5zEM6gqyN
         GeY5tghqPsuZ4V46aJb/OTr+TXPrhqrV5n+CPzInP33cMR5GvQsexob69elm1NAhjnUR
         BvHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        fh=lQsLto2RHWVlmbGGxqy2xcYJPebDysv7pl/R0Sz8rXg=;
        b=LI+FvgA13LtsvM9unFaMdWTLIhWA5eU++F/guDksucDlN/q54GK7r72juooGZL/eDk
         2U+xxRbP/zOoXc3/HgbGfqr4nUyIvlxeLsKX5Xl0yEjl/jf+0xHac482nlTNDnE9ye1n
         Ye5zC7KfeGioflIMb6a8Zhp4t+wduFES4qbrU2itav2fNuIEc1vR1iVCCiBgGtncw+UQ
         /cE8ZxlfOsNnpnWnSSSie8ezOgWnghAjJGEqW33IyMOgwQ/MhB/cRsUDexLG9HGnelaz
         3V/6FlDNSuU03kJEnz/AR4+RqNCh7i89UtHVzIEXel9CtP3chnT3q8qYP2MISE0BA0fl
         QV5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521686; x=1799126486; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=rdLyCPs79Rtu0ffSTIyNdAgNMXQJvE2gA0bcBqfWPSchSrMJK97PhIQgGh+3FP68RD
         ZgQ4RptdOLmhcHxWM5Fgofkz+lzGyhdPEg8XbgDCluBjyyZU4IhplIJanaaIz/BtPs9y
         IeBWSe+ENprId2X9+8oMRleSG1PHLcqqp9KvQst/bW2/FPPG9yjuSKaWW48db7dAaUe4
         ZkBQrmp10PM7cMXlmY8EkTtTWsJggUUIs6IBcj32dqKQAIW9So3/NXJoVuLqojcJjJxF
         Ap3tUrq8hM6YaaAfBzdCAfQ6WmH8mj6VYv2gq39RwioBfdJqXb3dy8sLu3VIGiZ4V3Of
         sfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521686; x=1799126486;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=I3XwPgTyoRjGiIxyRrtduO5Fwyp300hZAVLohnblNKgLbB8WUGPjCSI+G2B5lLQT5n
         lOG0/zEJkAzSCH4qzmawrjyJftSD0vzjgTgTeQ1ZVMLPoepvDWpwW1NxCCUdujv5JiNu
         zWdgFVPBqszOBjZwovXfHb8zusjq2x5cIU0xFqc0eC+CX6NG56ku/peC2YgAfxbqI1Lx
         lvbMUYaBHFB3mVMuKBEqqSR88aFmY2Ku9IgMhjyE2LYlpSiNuYY1I/DLYCwZw8PBSSKK
         h5myhxHlue7IA7tqV3O7T86pLZsMWdAH/tBFbpIx9Pg28R/Ksyr+qSIr9gKkoIPXz0ca
         9BcQ==
X-Forwarded-Encrypted: i=1; AL+hErExoLenSozpaplMAcQ8JH8GsmKepHjIh+BWjXWjdBHZ5OyxAxt1D2MQ5WgeIfcQu+B1sCJHC3BzFJVgqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUo64sGDloi+GqOJOAJqdFHbUsqdKPL/jhSQgsi7DtKr+a+PHu
	1JQxblMGPFdpV6lYYmGRnGdtG3f18GIeRh4pSCOpilo+38odJFe3BfX/6DQaMUQBL5EpHz8ss0A
	TWB3CSHdFVGFcj9U4O+wUmRuLLXf5NjA=
X-Gm-Gg: AZFdTZdaJxCfUIWm3JF/PRDD+AkJ1sDp4XiL05g6Ss7dWlbZzKr+OS76RlSFznM9iMh
	YVV63vAQ9oXgit+UaNh6Wr7zWDPJggfLR3lym6AWJpb76PxEy2Z9ubcLpOHbpR/btCIsgtTo+sL
	oPYFvBeP00Z+5VPj6LSmxEKzqMzFHFjqCRxhzBmtQQ1eU1fuk1Y7pg2XTSgJDg6CNH06Lv+HvRJ
	7vm+3tijpOIOVoUatWTOjLzmC9GbK6swPvX/Q1lzLMWjzz0LDjCU0xOApP6UbV2009/NP9pRsmh
	MqOHisBYRbn2Y4Dqz1Navc0VcEfxLuNXzF+FrCJBAmyKT16s+LWrWJSKrw8q83UhjPZiJJwDZ2G
	ZM2Eph/SazUMZY1+yf6X+KppZ4L1638SIragUYMVQM56O9i5sI9eWl47lvMv9dz63CKnzQR3Wk8
	BkTAQCusygNHpWi9q2sHHG9plOWi58XCA4gIbu09qdKHxAo/YJx0vtjxJYd4JmGHtPFsENAg==
X-Received: by 2002:a17:903:2447:b0:2f7:27b3:2c16 with SMTP id
 d9443c01a7336-2f772152393mr146471225ad.21.1798521685750; Mon, 28 Dec 2026
 21:21:25 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228111426.153806-1-phucduc.bui@gmail.com> <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
In-Reply-To: <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 29 Dec 2026 12:21:14 +0700
X-Gm-Features: Aa3M54rWIu5U5DOt9X6tn2no3sCUBjnGmvN5YB6_u3wIa042G8t5uxrhhtmkC_8
Message-ID: <CAABR9nHuw9QLLt0ZpsUadKCSGZ2m_t39LiLdf-1nVxrH=AydDg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM
 clock management
To: Mark Brown <broonie@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

>
> I already have v2 in my CI queue, please send an incremental change for
> the blank line.

OK, I'll send an incremental patch for the blank line. Thanks!

Best regards,
Phuc
