Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688527;
	b=tR/J2NIKttqgWhI2mhWmNoKsL0PKzTy4AseOEg+dwtVwG0OPDXWg7AwRHageQN+9Tc2+
	 3eV4o2YLcOAdJ2QK94BfLrGbNkTo+DjGyvSDtv7nhtjLJadWzzXAcFN+ADAE/IFW/+AJy
	 O8iHoH7P3QNRqkSe9kNnsh8OWAdG2UAO4wO1M+tPAp7TIMfnoP1UzwstpMmiodmja2xMQ
	 XxK7mR/3Wsiu+XPZXtLuziVfimNsmh/pt26VzoAkUMv+LguvHxCdY3avYZnMW5W0Sl+Mj
	 W23drbj66SeGDYgxPWTKiKnWaEevChDjdlf+ZmuPZblX30cKeVPNiwR+lPaJBv/oEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
	b=fbbSxzIL1a9dwKTKzT4tHj5gz8GwZXeoZ7T+d5NI9MBOjVL9WpqKj6g9RyQb6GCbVTG1
	 NMc/zv6xZ/RzvVzvLOjZvfbbAkDAyYwz/GS8QVZO+JBvNMu3nWX+JVeMXS0vziga4DrBW
	 GAqFJnsMS0VF6DgTTqT96TT/O7QbQ8PQLdc5c+SMEY+BjeKrQ52w4RCjqIr7GIADsIyud
	 JD1UzMtHaTQhy3OYUnsBbCP1BZfPmlhnn7yi65GZlpfOE161097lI0Ymz1orYNPuBf0Sv
	 D6l0aAkVOPh/plaFP2C//XQhrpyXGU1O3ZZBLKkHMv3CCITakdJ9xLnGK7jOEk2QOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwT8RnDQ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4988B606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 00:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4988B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwT8RnDQ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04fab527eso35235845ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 16:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688526; x=1797293326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
        b=LwT8RnDQapxp+c9JxrCR6OtoZKN5UaWr4dUL4QkYrn1p4wKH3wWdzn4K21PaKFkPTr
         YDOJs1+z20WQS5UvaYokTv7IMm/e8YgTpHFx++WAc1c4J/g+FVfE/iYHcyMSOhnCNUMw
         4UBi2oQU9RkB+4vb+W2Cn71IOhp/Fpcj4zJgt/eiu8uyO7cHWm2DNXFnGYj7in43oSk1
         SwG1qQa0Qqm3bYhnqnuQ54/PwqCPHVbw4gkD9fDH6N2gxR6NOsWbnawRW4MkTcjU3kCU
         RvIy3xnaXNBcP3CXCR1UUEYUnQdN2rJM+8bvvW/LnJgoLKrCfbWxxQCbLHi4CMGArXRW
         jxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688526; x=1797293326;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPSTOBK3ZpDsxaUptY0po5gj/ekCd56W6Qng3+YmDEY=;
        b=NP4U8lCSx2jmVTD8tMmwryQf8hgNswNhPG1CTzpe104bsHE3+BNoIYEzWVo8B1FzE3
         z5xNUfVM3KcoJ+DlnAZHz4Vt+9+5OwPY4ZbFAJRmJEgnWutE9eqlTrwEfrNB+HPab2/S
         ui8dW0fU2mvLAtJ+afmbX2iskp9nTd5KyYv78trmD2nC35AFLiFIZan/R4eRuafI3CNp
         n3qZxgn2CnwGDQ+dk6zl7AIzj++S4KeSZ8Ur3HpYMphBdu+40Z6wN5++OslA3Od1BSZB
         UfS878MStmp1PUChz9Gs+Jr/75HdnXhNFY6QOpmjPKxZ5u+8rMeaQAFjNSvnedBDRMAu
         K19A==
X-Forwarded-Encrypted: i=1; AL+hErGvTq1/unzORi/Jv5ugasBoNFxSB7FX7Fy8Iv2VyQnC0fwJSIU3RCqXz4FC6v3HHwdeC0WGj6sX6ezFoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ciXrYoerbkvdqg9RIA7zPGC+hnbYMncejCh5wODbGkBxj6LK
	N6rNnq0XY9LlI5APLIQrTmjZ94VQfRZ4jz2gdkplXqiViqdXeJWH2ng9
X-Gm-Gg: AZFdTZdcSTNNa3aqMyU4mXyXo/sybJywu4CvdKkjbhfqbUaRsWDs/NjFEuI6AIk1zCm
	Eh4etmRoLiAzUKpdgfnl7owtgXzweM07auKKt6MAmRtX8B43siX8wQBpgsxnZzOFGHWxj7GJIi4
	AmrEeyNxIULMv7zf7nq8Diop7b3F2622kVNpXo+dWHDOXPanozCYm7cZTv/pUNA2XQrsrGtsTL1
	DNro4qLydQAmPDwKwaeAtU5KOXh7+El/lRS7RfXkFptV+XRtVn1EwKTfnUQ3D7GFOPWaWyVdrym
	R6eadpeZApma/H5uYjqGy61y7pJgE2aRt9QjlcEqjTpHYLD0+yGh8St8gDb7Sr+j+pzWdMfPye2
	Q8K+qhZLhV1UeGlJUSRK2PkRbzMW2fk2BpRuFD8i069peC8kiiKXvO3WgxKATtzTmzxEj0UuQn9
	RLq8BNKfBJvqZIYvIARN54Hgsgb1Ab4veSrbKbY9avdYfoZWW+ZF5yg3lIlX8hU3/1mGlp5dDBd
	mL/AJqrzzbXnONY4vxmcEeMH+bKQsNE4kIuFNxregni9XjCunTwIcRRtTxyUHcyfcf5nwBI4Caa
	STQ05MvZTbytSQv3f7kqISY+nQh/T41MqxyBGxmOXmncK7Q=
X-Received: by 2002:a17:90b:5644:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b7e55da249mr6173548a91.29.1796688526476;
        Mon, 07 Dec 2026 16:08:46 -0800 (PST)
Received: from [10.25.164.32] ([128.77.72.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm1319707a91.7.2026.12.07.16.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:08:46 -0800 (PST)
Message-ID: <52d0b20d-9798-46b6-bec2-5cb581448d0d@gmail.com>
Date: Tue, 8 Dec 2026 08:08:37 +0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>,
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
 <20261207114353.491662-3-phucduc.bui@gmail.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <20261207114353.491662-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/2026 7:43 PM, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Use devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically and remove the redundant remove callback.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Chancel Liu <chancel.liu@gmail.com>

Regards,
Chancel Liu
