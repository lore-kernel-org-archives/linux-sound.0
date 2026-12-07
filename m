Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648042;
	b=yrJDy2hkdnRE2bSWYeWUfsTA18qPU+3p56et4TC/yJEw1UgsMK3uZ6caZAnCMqgiIr9J
	 U3iRe4m3JLDkPlADPPfGlnqhzcS2AtRnPdbcZThmAA1CSiIxv55uRLz86UiZGh+CKiBiJ
	 eJxJv0emlsWSU/ajRPeCHJlqTPVgui5SCkmV38F17KLqHNyEY3AT6osxrbUbSG7pXZgVZ
	 NzTXC5yCHZv0GN9wuS381WmjeoDvn+uJeUoeQwnaC3FUJ7cQFo3QoIXc7qIIiagY1VIo5
	 jt/xTvKUvLCbdZUd+aeB6Yjt3FJZA2y+0HNQrPC7IgpQ85450k6myVaYekXrHOhU6vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
	b=x53dGY/NQYqqh57J3OXyREJJT+/OnS2vEOYQIJNIk39zjfDvE62sBqGdmsK8Fg0E2YUD
	 zJCW0/+OZFrXnruGExxLwD5Ag0EfmZoGd3FJLtSGUhktnChjHkdf8ppfrWRTrqmXVJtPr
	 sv0PpET2N1OpXmwDwWMy+aFmLaTUE/gJyRT1zivKXPXEZ6sU6JSMzeTj5sy8ovKqW2b1Q
	 MUgTV2/f1jh5T4FGiuMLj+tjFIE7TH1Tr2yu5b4VlhoNVO0uZOnvsPtFIhbvaKFPE1Y83
	 cNkU3z1+wyceajpJ/SFufhlD/L/JLft2q5XHqit9kVOSN+pSPaO/0XgdK8/jI64FXRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uySjnVv/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117C0606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uySjnVv/
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c37939f91fso2309129e87.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 04:54:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648040; cv=none;
        d=google.com; s=arc-20260327;
        b=a7ARTRl16Fq6m7lyhtxAdF8nCMUHzUn6rWSOEh6ygqzAJd7PYTE0M29JDKzDukWcfS
         S/Jz6JGLLl2YaPPZ0TB+M5z102JyHhvTD6EefmCPgU634m1Q3WL3yyh+TZHLyyP/dIju
         CVusaLEepeCgKUn0I1uhdHTvj0v/3B1dLvzdrGZCWmucmgq5/nygHjbAig/qJTd4TL5L
         rMNP6rdp6Yy7A8M740KO9GJ9bwG1Fhh7V7QkdbJ7u/p4qK5SKxCURjzwwP3Z0VsR3QXZ
         t8ewvax1qcJ00pYpfEIkTf0N9Z8FCrYbTwsDCTmjPULUr4d96RKLN+idZ1kCIW6r6B0/
         rsLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        fh=oA9b0Ws7vuoOJwTVQ5svOHfLBZYpqcbyXJhYfRWWsl8=;
        b=Ng9IdZoWPJ9CgtlEJ5wjKy63vf4HS5Zn//Qz0137UAKuSMeWtPWaee/BsxZeb0VTvM
         xZL1dQKE9XMQ1fcG/VPU+vm7+G0T9kIwHJLLMJiqxeFIEUdX40tYLxcGCJR3B/EByMIS
         RqXKsjEEXYEjIvlp9zSAymeZP3gvqGHPdp3jvr7oa5EAqe8xYiGzzDJPfnHT+9adTYX0
         wi9G0iroEnzkxHKsIfxzjI1mQ9KsERMn7yWlCS6bl96zaRQzwVdHSoAfDUFCEAyaDGyl
         kNupyx1K+vjvqZjgg+7BqNIHJRCF0NXb+lNDjh9hLY8691C4mpAXQWEb9Heh/odbgpa/
         tDaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648040; x=1797252840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=uySjnVv/xYO5jfLE4xF3EWSGyFnuG/uuouKq9kgAiUUG+udjyUruFv6YqCox+Drgvk
         Y1J9ldEO3uRaJg43f2K89u2728jqzMGA+/JF2CKo2VyrZnMkvhlwuMO1XacFH29sBkEN
         jM6FkbFPNU7fbCeqETvAPUH7Eqz5T7gXgQHJ+Iq9oEtgPf3s2YTR7r5iE8EgVpjIUBkr
         JcTnP0cY2//+vVz4sGV48CYk/aHZhE1llQjsn8FEdIr7thYHcqzp4Q0H8jaUb5fVig5q
         ifNIl9ZVnOBhhY52gpZ4uoH8Ym48Xx7BfmIIGr8o0oxyt23JwXAnBpHZ5NfMiIYDjdzy
         vrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648040; x=1797252840;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UGDkyP8UrbPRhMmNUcC0lFcxNSU8lE8vtZHixODiCJs=;
        b=iO30B9SBL6nxCjGKz1xw4a4KWWfuAT1/OKfkhV2mMEuknX9WUpak3kE+aGE0Ray18k
         AJs0yLMq8CrIIjd73Ivb6rzYA4pC2Ivny3Nlsd6YfRxFVoMa0r6ecT8i77xQS8DXuu9a
         E+ULhdigozEBJzAzm26lDhFnIZJOU9XTtzHTmuzztnLJFJKb6NIj5hR8REwahO8h+7Ku
         pX0AAFJXq2xA6TZgwxMTNEWt8jq3t9tmnMFf0tLb7pjfL/nGIXNqeubvIacDIMtcacaQ
         Jm6bNx1aqqf6sAC3AK3EnMgoVDyGCUxaRjHdtqiqg6y2c3Gc72eFr+3Xv//Q2h1mxT2l
         ZdJA==
X-Forwarded-Encrypted: i=1; AL+hErFcm3R+ShDeEH2buKc/E4mJ6kVdcnpsHRHIKSXWema5GJaW2xKze1gk/Duqbg5UqM2rRcUPYPr85h8G5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZxIpKIw8UtCTnptoTGpWnnTt4qyalVwmcjFAV5+S4Yr4zhhO9
	FzUe0RZfDwaonncuXMj4FS4PFARIA4SFq3JjQUp2JMlz914SSDj7Pd9ERRgSZVGgCAKwbRvsKMH
	Pg5RrOSQIdrCynC1BLEbxjVT/2v58r2E=
X-Gm-Gg: AZFdTZeJa6798spAqpkuZx927GReVrTfsGSEX+xStkduenjvsjDBV6SW3pEObAVXXkQ
	BMD97i1xmiQcxO+/tJg//VFU3LcSPo4z5YgclMxf9POXfMdSLN1LbAiX/JCPB+L6DGDpQdSTQ10
	9CsMRQ1aO5zhy/NNm6gqNUb0+1Srnw/2FsfgY7jMTlOsye9sszNbaA1F/vnr2wpcfycR5gnj64C
	p52VUA8fQWz5hjEaY0/9yG5oYOQifzdV89idW7h+kReIkThm1dZcTxWV1u5hV1UMRvT6Y7f8tX/
	OT0biqqG/mDVFqohm7T2rihmXCSPpaQ8NxPhZasFVeONn6u0FohvsBpOP97xRw6HeOE87Zc9hu5
	6eTdgfZxw3VU4oa2BxKosRWWVlzJjcvUpDXwSou4=
X-Received: by 2002:a05:6512:6d1:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c3a2dc197dmr403957e87.17.1796648040044; Mon, 07 Dec 2026
 04:54:00 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com> <179662836550.586375.6380650501100407104.b4-reply@b4>
In-Reply-To: <179662836550.586375.6380650501100407104.b4-reply@b4>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Mon, 7 Dec 2026 09:53:22 -0300
X-Gm-Features: Aa3M54pM2s7UZ3uw_ozGVAF3Q6ltdT-htTewdIMTKnpJlNv96qkqhthCLd0bTwM
Message-ID: <CANxzQdF1G=riZR2i0pYSxCq1_9Ln_DV6agYBoOuwEwEC6HzX4A@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Martin Botka <martin.botka@somainline.org>, Alexey Minnekhanov <alexeymin@minlexx.ru>, 
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-07 08:26 +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 23:01 -0300, Fabricio Akio wrote:
> > +      - items:
> > +          - const: qcom,slim-ngd-v2.0.0 # for SDM630
>
> Not really needed. We do not document each version. Optionally we could
> switch to SoC based compatibles.

Understood, I will drop the version. In v2 the SDM630's controller gets
a SoC-specific compatible, with the existing one as the fallback:

  compatible = "qcom,sdm630-slim-ngd", "qcom,slim-ngd-v2.1.0";

Thanks,
Fabricio
