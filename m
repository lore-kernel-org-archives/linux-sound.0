Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059773;
	b=OZwwJFdiBkSL5OPMR0p5RQzr153/wjyAkW3ibf3nr+C9AcQzO9dYhnaYRGKOXRWFwOwf
	 tbr5ghwqT0BJulp9OI6o/iUw2qui5HdCQERkOzRuhbl3ffm/jBeDI/Ri//EewUnxVGHrb
	 77AajDLMMWZACjYDt371MxW1k733gIYieckl53z4q4uhifRetzYwLmhL6YmFYTQStvbtV
	 wRHfyJ+1BBrYaeggQyIeVBWjvbVT5hHMpP1kANNEP8DEAGRY/nnTkK+KE5KKdOjOOmT/l
	 pv9+KAqjZTvjOhoFxjpWOxXOinFi5+2EJ5Ea7FNCK3miICta7eMidFzl0C27kOdDQpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
	b=D0yhazRKSuOaCKZZcSwYiy1W3vWOT7Sn+ToJhG1Qq2gfUTHVXEN74qG3ZQWo8BZKc+st
	 9Wl8ttETgrGOKCI4Yy+Am8DvGM0+sZwu5u3ovZJEdBdeWAYnDXImI0kIjyqBhdLlFsOdG
	 /TYUdIVLiQqZuEWxAPnC8C4Ioh5NeBltE6xYCbaNMJRWt4vRDXVMRpIOxjXyZMCrP+Nxn
	 d6NIK/6LqaIRb2QeFMCMgWe75B4tfJLzk0NcZO9vm9cCUHEyUO/MKUGgLWgKQEKqS+2Tf
	 2L9rS8Kl4N9735pSNlgAEG1vwJaIFbv/0GEjeNnIFryp1/NAca9DHRVmJsdrMg9sGww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205B0606A334
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 21:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c36fa0so2002240a34.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059772; cv=none;
        d=google.com; s=arc-20260327;
        b=Q9xXJ0lcKEBh/UDS34GTug4kTmCULmV+j1mr5pZZvy3dl4Wb1jdHEJkcmnG+AQ14Oz
         fbM9avv4f/RASiiA6GJ9kbJuiPH6m6e5ST9HjhXA8PV+3hRJHKUpVoZvLk5Rf/Nv5u7D
         Fj9YGNKMLt/bxmG0zqK9S07UuAd1MxYLccWAPpEB7GwGnqvoORKnRlvFt0yOkakrfcGh
         +cq7Giajjz3ABVJusc2VrYKXSXbLGieDb3yRBHRF83DbY1q2Orc9krsjhZtDkzQ6j/id
         cSHXW9sHL7DG4/jb/bB2hF3PLJavh5bH1FARwbPy2sa4+0BOsn9kYtIYI+GD1ca14cjS
         AxzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        fh=T3B7PQ2TfGFZT8T5bHc42j+UrWi3MDJDZpjp3glENhY=;
        b=RE2et5xk6jbao8+8N1+DuLhMLDa10NNEZvYwU18TcYRKSh2SZU3ZkD46TD6RBMbfoO
         BNNLUdgjfUgcpqJYizzzR6jtDtF602Y4CfDbTecyxHJnNlqvZLskUXCj5GbTOM+aBzZ1
         j06r2qudxmc3/mTdqkT4ek/hdH5j91iEAhZDZ4OZzlTjKDV95S8sasCmXSoYRtGEAYxN
         OpqVEk/J6dIsSedb3YO0RCA/L1ZzBM1DtFmZ6FSD486IqSfgRyhPKpBkewI6WCITAVJa
         bA2L92lX6WUStoftKIs7wQpNC0GRKS5qrDKbzQ4Ibz6+GPUUwAQLwbYiEHR68YgPyjCA
         ZuRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059772; x=1798664572; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=KrtIWJdFiN9DJIGjLNOIIR5DG5AMzIPszd7ajAm1J5uWmZgLCrv1YtFqPBMyLZT6IB
         yTrFZQlUdC296hng0PIucO6fTKOhXHhSvS1Vuk7wAzzg6/tm9Ql4iMylHtmVaOzVO8Cw
         LSIY5nA2V9Icr0mzpcWue0Gczi/S2cTIvUyMkqcxHqoy9QVzz0UT12Wy1l3+A7lUMpGq
         a8dhQmX2e8HFt9QWHVbJ65fLfFlYhTEWYPLOBRFTWzeFg2iZjVnMHoDYohvk8ce57vrH
         /JeENQRExVllarWHoF3xlA5qf9DFfldH6bzg80FcZakN83Og8ccGTESQyudUVXCMnUQh
         ASFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059772; x=1798664572;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=0hoZpiF/2x6v7HQR4xL+J74aIejB+76iyo5aMmQ9tKvqAbU9ZmXy6yKkpSxaJeTMvn
         RDgrRatNpMjGPeh0sn62OC/yWfTtAnVqVUUg87gF3dVO6X9aZpti+p2HuxM7Escee7df
         OdXhl2mY5unZ+T5NK18Vwwfo8dbAKpGtRkHgOY6zdQwBj0k/yAUKCouAXB/A5j0x1Z/B
         hMhUEInVpn6P1buyEWxH6XVr/WXY1gnwZjm3/lW6LQdIWyHmzGhmLsQm8iX1ZqOk0BHL
         W/futW3KXLK/4ri5xtfCHRjs9RKi+J2ni9FQvohYyO8BTzC1/Qare0QzfdMhwSUgdnE7
         LpLg==
X-Forwarded-Encrypted: i=1; AL+hErGy8rpVFPMEBB/WB3x2NDyORpvs25/d8HqnLizu3GLnoBB42v9l3qAaBjnow6xVzxhlbSI0WLqG2j0tQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHsaCAh5ix+oudV+aaadK5y78rWtQeh20vJJwGbo+CqwZBSZPl
	Qnm7KhuE6hpXAJtLoMEa/wtTlFTTyCR1Uzq4A1C7Ocf44bMbTKA9J1UD2rMDsrqDqROD63WTuil
	UrM9dqqMw/xNlV1CY19Ld86Yt/dX/EPE=
X-Gm-Gg: AZFdTZfIJ9IfmilplenLncC0n+7J73EP3crsb9vpHUBI7BowORYXQ0hbtbx5dav0cUC
	kg+TvANxEF3uNkigYzv7+fGg+5OoQ/nk67KUooRy3DWOkrw5ngCe5R6YCjA5NrgVFE8rIZMGR/J
	gyx7D8jLMQg56MhzWnWa5bWSoAhol0Jvsqma8YbOzQXRSQHw+++SCx+nnjr3ePSukdBJhb/jjpR
	3d6oZ+EHqK+CzxWrjqNNymgEMk5yFmRiRB+vljYCa7xHwSrFvr3qw3fD6i3LCqhHQlN1Gz0gCl1
	WSYPIvzlvzIukip9isLw5xpX0w4sIRHBv8kI9Xgq3JWBa4uLEII7G9mlUYccx3bdlDWdzt8WpUI
	V/a2KTDbZyUPnwQzs4XZERG8vMV1Fq80a5ZBl/BRnIApNaz0XQ0x9EziSk3Y5
X-Received: by 2002:a05:6830:2304:b0:866:6de4:e98b with SMTP id
 46e09a7af769-8667b641f7cmr5133573a34.31.1798059772017; Wed, 23 Dec 2026
 13:02:52 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
 <20261212105538.1061143-1-fabricioakio@gmail.com> <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 18:02:15 -0300
X-Gm-Features: Aa3M54pAoPm9PwtsEuGJgRsn6ABzccertgNtVOonjfiHJH5iaMpVQtB5lUMJgDg
Message-ID: <CANxzQdGH1rj4zJcEDrD3p9wLvYyjO12bOE50g9CeAXxcbMa9BQ@mail.gmail.com>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: srini@kernel.org, gregkh@linuxfoundation.org, 
	bjorn.andersson@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Guangshuo,

Thanks for the quick fix! I tested the same path that crashed before on
my Moto X4, an ADSP crash during playback, and now it works: the ADSP
recovers and sound plays again.

Tested-by: Fabricio Akio <fabricioakio@gmail.com>

Fabricio
