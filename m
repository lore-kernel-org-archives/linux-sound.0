Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656055;
	b=n15iWGa8iqMgCpsBhqAEdfyCJh4UjyzCp0c0s2JysbFYH8A5hdNdvy4IZ93exNjHROsS
	 4yWxYjobv6YKpWlZlQfMp5jhH43T+qCvN6dFFt7trHkWBWtpyFH9icwf1qfvNdqr429Fu
	 uym95CpNleHDUdIFFFBi24NzNpQ2pco4DJlgKNd+gYXDBFPUAKAIJh089PDwg1rNNd6o4
	 oaLdCIaP9LQ1fDKlLeCizKVCNv77NMwp8OGzjsQLGuR1XBLtBNxlnlOUBRO1aXNapYPN5
	 EvK/QBZpy2Tu7EhTthQul87I7bwdvHB90BgANhcJNmogacQOajPfODmcrc9D7wm6Gbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=uSn6EYl7NCZnEfUL0e37gfmfQjuwBWenmf161zql2Xg=;
	b=s+CiXqj3WKN+52Sc+h1KZu9cm+oYkBOxMiGsb/2Dw9/8D8DE5mfVTu3lx0yLUA+zB2G2
	 CcIxix0B0ey3AqSqSZLgAYngYZ3QDO9ArGuPBWFsVr/NSV9z95nlGJOrbfrIAjWA/neUM
	 vS6SrBGDzbgeMRxsvunI5Eyoegrr+1XLcIMg2XNTRGWSCilCcemGdOqrgLOxMP9W3Nev6
	 77cMFyGeQKUQ5cyWU9Om6Vh5wNdF70puQIcBOpKd60P4LGwNSqCxjThZpSBF6c9NvqvF6
	 UGOv5g+cmux7AvmL2TihhG97sQU0Fz+96mu0MsNj3O366V7a3hM+LIXsDVnHFCw6wwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wju2Mk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C1A606A6A3
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C1A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wju2Mk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2993094f8f.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 07:07:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656052; cv=none;
        d=google.com; s=arc-20260327;
        b=QOJrUOiPlEzveUjuJMQF7nSg1kL3aUijkTZ79xIpMiI9PkybWPDhQ0jWhYKHX82OvW
         IMHP9m7RnpQ1vptUGVnbEuzx7Y4yPFqoDCpszeMi5cjM9Mcwg6S4tfyxKGhyd/ZyUZnH
         nkR/uibByPx22E/y1oj7pqa4/dP6HmLe/z9JPh/m3yoqFwGHSWdTfowCUE/CcAhxzktK
         rfdku1EQT4iOBrQgVBjmyYVyjt6gmh9f0WD3xrAuYfYP/oSz47kbTZoPYUa4wG9PA0Kk
         /4mWjadWGWyhxBFPMA/vZ+owCw8UY+uPswekyic0rrsC0KHfPHg1iAHdzCGRHfFa2Rju
         LCaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uSn6EYl7NCZnEfUL0e37gfmfQjuwBWenmf161zql2Xg=;
        fh=V8W0TViz8XU8Pp8/scINkR8Za+A0ROkPCVAQr2owVZg=;
        b=r6cWMNDlJySxFuS0jdbik405SVTw3yNHGkqUPqmRJFuHaEfJsk6obXyqtCBcs85DKf
         9ubsgz309PCC47LZnlYlvlhmADqiLvVl0fwx5Mb9AlYj/5zvL41UDIC/zlwT+16evzWD
         IRzekyDLySrc2ulZqaP2oGPFt/vcD6hVBzsxuqZtUKUfdRysstIGJvWKYG/GmGahxrWj
         Go/BT2+0lsid3tzF8+YGpjeiBTZBDc+zvRIlEb8dXzkv/jgLq4OMVs9Mi2rTV0ZevDat
         AXDnjZMqgM5HP5VLiHsfPOQ9vvdGsk8uKF6DzZ1dnYgtwM9vV5oF8A0n7E2jFoIlqBw3
         C2ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656052; x=1797260852; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSn6EYl7NCZnEfUL0e37gfmfQjuwBWenmf161zql2Xg=;
        b=m0wju2Mkr8bVSiEy6TqCH72utiz+d1P8bezHFJyKggaSg6gIycOmh5XXBKj7uW+w6d
         BnO7Hx5T9Fj4cQtQzURjHKzmiEV3wvYJ2/alqt3dKusj/ffBkRuXlQvs4D0cMV+X1GNt
         hNC6BXbm+N/yzMX6+Cf4fKcg3XYiegkeDAgePKMAwnwruD0ztW6MkGhN3eL3paQeVCmy
         nvRkccDbIuAbrdJ9s7fDZbJDnYzhy8OXs9CxlrthOJbndwa0ArIGugnAS4I15HDl21kR
         7EmUwgS9FfHomTnNT2rR1OoHx/zRMplopCxTjmBuksj0u+NQFwjo2YWUH6bvLQviN13v
         vw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656052; x=1797260852;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uSn6EYl7NCZnEfUL0e37gfmfQjuwBWenmf161zql2Xg=;
        b=GcDOCO2/tNhmR4WlL/K6ksz61r1kZ28v4QgGW6mkLCY9OrKfXkln//slHs1UpzHR0z
         LDSKvGqpzOoYyzOiN9KPnqX0afcLslfrQz6UlTjZML+stid0hBTC8TRQolq6nkX8wj+D
         bxTRsajEiFLN6gwrjRIZHnSdDVs/CdgN625TwxlHzObzcm9Q3ZCnx+eWxoN/FXM8/KKl
         6Qv+wzixR/lhw5aMfg4rUKH29oTlRUfsmK10femqcDa5T3oSMrJMQnxrqlnkYv3pe3A5
         gy930R2YEjnZXqqD8HNlxiNXyYWx4lvj7CheUx95IzRimK9xEEJMaBZLr6GSfUNIER2H
         cTJA==
X-Gm-Message-State: AB4q+uHPyWmBmuiYA002kxcq+5opYtQPHrjnL68umdBzg2oTFoj5pIT6
	26XN56wjqGnegWD6sZ+HHBnlMImnf8XJcs5r5RoXORKX6diMb8Nc2RK/ZFKoD2e+V+4XAXt2Wtq
	WEozTUAcVBPAYJbzsrUmbp7Dc5+ThOTI=
X-Gm-Gg: AZFdTZf8CLOb70ZiMCA9OQrX2PGvBMtEkMWYl7M3IdqcOtAGgEgHbEwuyamI/JDadxW
	DsccRRegXrtjAijJDGfpoP97JSTBJBZsEhYQNFhoK5bI/NoaGalCociJ3UlBCE6Wv+C/4OBJ7E0
	+jxqq2TP1ERISAPlq/bqh42fZzEJlIEQwIDKA1qmvgrZ9nmGON43CEx2oB0301eBxblbtmirEbK
	ePq0K5BkIRbH+ooMM98+qQbRNIEqVFKdJC/euXTjbfX9hsPm2J5LhswTLj6Cyodq6oxnGNnuMIu
	ZQupez3uFbtLtnbF2TH3Hd4B9RKDBflK49M2v30iv2Hn2psDgKlfunU4NOxI9wP13iKNBdrnLJc
	D09Talmy+e0y8XUW1wASfxB5dcdIRdr8kMl+1f1i8aDFpbvTeYokZmngaPimBPaV0F2e2T6Hh+G
	z3of+AUi97FTmViWYvpZ2+nts3vZo5qizjt6NHOyOQ6lEqyEiVLp3a
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id
 ffacd0b85a97d-4d1e92857c1mr21964156f8f.23.1796656051879; Mon, 07 Dec 2026
 07:07:31 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?UHLDqW5vbT8gQWhtZWQ=?= <ahmedabdelmoumen05@gmail.com>
Date: Mon, 7 Dec 2026 15:07:20 +0000
X-Gm-Features: Aa3M54p3q7dfw_KAT5pqehupAGM9Qab2Xg4md6BqRa_-dGnw9Jvj14qjZFnOwYE
Message-ID: <CAN+TWHTgfPbZyUb3mJtu45tznnrNHgEd1WtAw4_71K6jw46xCQ@mail.gmail.com>
Subject: [REQUEST] Add Reported-by tag to d9e82ee7fd51 ("ALSA: pcm: oss:
 Prohibit linking from/to OSS substream")
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Takashi,

Thank you for picking up and merging the four ALSA PCM OSS fixes into
your sound tree.

Three of the four commits carry a Reported-by tag crediting me:

  c4790521209b ("Avoid forcibly changing to OPEN state at hw_params errors")
  b65a25d2ac32 ("Reject hw_params with buffer size changes while mmapped")
  5e851184a088 ("Prohibit buffer (re-)allocation/free during mmap")

However, the fourth commit is missing it:

  d9e82ee7fd51 ("Prohibit linking from/to OSS substream")

Could you please amend that commit to include:

  Reported-by: Ahmed Abdelmoemen <ai@drag-and-code-tunisia.com>

before the for-linus branch is pulled into mainline? This would ensure
the credit is in place when the kernel CNA assigns CVEs after the
stable backports.

Thanks,
Ahmed Abdelmoemen
