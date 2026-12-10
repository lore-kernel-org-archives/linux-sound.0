Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937020;
	b=0RUrPYOVQV+b/uQ2xvGgsGOJuujXl/hNKyB7gpZCKf6DO48LatEadB2+hw4g7XZ4mv+u
	 +xOwAmf1F/QLtplXVYQjE1eDPlRxgwpMroXFHtBgnvU3R2WnAWvZYQVX2xbBUrYAPOWfq
	 pC8cd2YL4JPMrQ7pf6fY9ah1PYaiFfm74TAjYHkfMAivgFDL/X7Z90cbsOCxK/bLqJajZ
	 xUyQGBWi4RH/VMnMeA81CrcDOR8Le9eAlToA92RIPh5vfs4zGNrPbDwXAUCZ1qPgMLQ6G
	 60B0Sv4Qnx4Q/59qkYKOAK+Blw0CXg4ludzjposbWBErJhS3Ov1fbIarRvP6cJc6beA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
	b=EFEOwgQsxUV6UUNEnMXqZdwmUuDje+/uMjqf7pK2qHdBVkEJNDCilsKO0KjPg9hsiYoi
	 xQMKXOgdH8Dg3KhroBzXg2oT+HUbC+cnhIovOydZGstjEuUTinJAKz928sFuIva2nmeEh
	 QSR5iud7P2xB/POGiMShqO4i2hJtiX17scf5ZBLCazyZs1a073oCUO1n9sj/8bCRgWL1M
	 uNM9rpN9TfGrc5aLslwAXwrYkpllLOnXXnlO246ez93vO5zvPhuQqr7v08JOvb0YoppPq
	 RACxklTOzBQS4yuGhIk11+lMsWzutbMuULYkuSSvFDOEthnfMmIcPq0QKSyWm6Az8CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/pNzavy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7846B606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7846B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/pNzavy
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ace304021eso314811fa.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937019; cv=none;
        d=google.com; s=arc-20260327;
        b=huE1ulZUwSarw56JaB9rulEPVCJ5MD8db1M10ijevYdYgdN/dJghZKcjmdg54K9+0Y
         7Zdrw6EAogDJBB9CNgtaGMKoze8cxh3AYwJoShBeDMS7hFhI4tiBrUpLjB8b30vv377r
         aA8qovLqqKeNbDXXSfQcIkb0SeyfP9YRPmo95mAflZQ9meKtHPFkv4BAhCtOVzaQZQLT
         7CME4EYx6WxojCBHDdtLYD3vlMf0zQmvxqI1tQEgTJlZddPM54iXvNAYnt8tEKJyJFma
         MKSCJ3zMdhAyJh2TshdcRjVlroBSvfol7MpyBuY1YtJlmbJzJOMWEW8EkXitAuWv0xiS
         MnUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        fh=kJtbA0F22V/Z4Pk4wuo2NAL35eyAcbk7xcvhbxRzvec=;
        b=YGV6PxiEJFkbupvnUlrFZgzPA0AQC6OQ4OVOxXVQkrVThnj+/INd2m9xOCJz3xkbWV
         NEndQVvgmhVjH019HkYsVEUjGjpEwyBQUfpgJZWVU3hRaG3D9odcTP8XzrqsYStNeUtN
         W7mOTcI60l+y/kquMqCjySPyFD96B0f3fE4hUdVbH0vCyOq2Sjtepg/UIhNbMle+UWIp
         4S+NtEVQDG7XhNyu6gnmOS4GDmwuqMVtS6J/SsMZGc2aFSBNR+QEqRrOHLkVD2m//02s
         rABQ+AijRkJkP0Kz4OKyminUBTXpmpjO3/aH0lfcftwm0pnMgDOyUaHz1f8RIUJrBvFT
         6o1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937019; x=1797541819; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=p/pNzavynpGD9YyZn4rihvSd9kw1/sbaOKsPFedMUxRsl//mQA0YuzeJL2UkUi8Yy1
         TDoW0iEpKo1eZkZQy8FgP+4pcnln54Qt48nt/ga+8GANn2Mx3aDXv93X5oxsqAjGkjeh
         VL//l2mtV+ECzWQBk/M0SFjmHNxES1Ilv5OsGjFlSMgpx4KsXE55IN2y2XYapK9sp4Zw
         woHQYSHWArbd3V410RfalrPOhw/WJmqSMIFusydh8gVo440WUitGJVM+Udc6FDaHfLTw
         9vLYQzsXOscUlU6wM/vfZ29yE5WFNe4aWz+Af2dzxOF3uiFQcZm9daw/xX+Z7FyiIFvE
         sz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937019; x=1797541819;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=jPnO5z/3p9jr5rHkd80a1/DRyPEmDRSX7oN/Q6ogjDVfoXxqOkpt9PFcjQRVplwmkT
         pAl8zX1y50VMFnVP+gmEpTdZCznGCHyy7uS2NsRMVfuHFjKjrW6e0s7qmYv6UsNu3rsb
         7arYnT29hWA46AA9A5dMb3NfqMy7LtI/RksfROsid3ZwrfQ5k7qA7GiLM6ULMPQJWa/A
         GIetKVzuFJUvjqvExzRhbjWonfNVhKBRRVvl5Z0NN8KiXcWKLN4dhYgsgP8ymuMrgW0O
         ry3j0F8amvSjHIpHa2q6Zbg1Lc3m86k4drVX/Vnu0Ue/3NF4/gKZAL5bmvr82Tm3ajr3
         D3WA==
X-Forwarded-Encrypted: i=1; AL+hErEjYnGQ9BFh2ozm6KG81RAF6hihRByxlyLUfvkzEweeEeEJGEYp1olJZ6H9koeWMGQLCcb/dn3v2TAcew==@vger.kernel.org
X-Gm-Message-State: AB4q+uHacaPldLRRAejsanGR4z0lR4kI2JXjaaj464obtqXC0gikB4qv
	khWUKVoAVlAXKhyuobffAngmnyyqn8by55oy6ORRbUtlqhrTIWFVhTfkFf0EioHAqDEpm1hgvsq
	+BO/VFG2y4ewPXpN77Pefn94g8m+j3TQ=
X-Gm-Gg: AZFdTZcvCCWm1MI35FHhWGJBecvffPwTnKPW6q5ZQNca6pk3IgH2dgMMH/aIi0jTeA2
	oUlfV4VCj3tssK8X/LYeerNFyY2cq3PfRqg66/+U5ShXwZydBBhcZhfeW5qTFTmq4BCPuUkYj4Y
	EZCwBZcKQKdOXP3FQv+QaE1+Nrdc7mLUC7yvj7xgLtGDMhmK/IhYxN/68PdvV0LB3pkAH6AeyLc
	6+N2+aLI5tZ2HMVUmvQBvZJ/TxWDaUdBIUxeVfmXWn3cmiBl7JoxjhsN7czto+HBW3P2scLXimi
	d4WflAv8QleiCYE/vbCm7bWfPQp1xNQRehyTOqnqWLniD/GRBdODA9gxX3vFq+4Yom/LjYg11uq
	pI/OIIQoFipcsymJ2ahKEDj34WtyaL97Mqk5JDbQy
X-Received: by 2002:a05:6512:6c6:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c505462de4mr106732e87.1.1796937018457; Thu, 10 Dec 2026
 13:10:18 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com> <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
In-Reply-To: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 10 Dec 2026 18:09:41 -0300
X-Gm-Features: Aa3M54r8Tz2TcJulIMqyhXRTDHR63FayAw9HAYODkPqjOKu9RUoD2ulBH7oQoTE
Message-ID: <CANxzQdEKDzRo8C2toWaWfQSXVPcqjy1knRrSRbt1Suv3sJKBfg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
	Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Are there any defines for that?

No. apq8096_init() in apq8096.c and sdm845_dai_init() in sdm845.c have
the same numbers as literals in their rx_ch[] and tx_ch[] arrays, 144
up and 128 up. I can add defines for the two bases in v3.

Thanks,
Fabricio
