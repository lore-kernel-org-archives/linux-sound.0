Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881822;
	b=w1h1wOSCK8falKsc+nCRLcyp1CM1T1dMASbVMa+ayMW7bfWAFwbW/WNSWGUf9FIpltMV
	 UxicLVW5DigPHX2fBOZdVyZfub94q1b3HZ619WHh/+OwdaJU9GX/Chi3yKauYB6YY4M/m
	 TrbfRkSVAU8bqhVcwx0BY2i/wrUitzcYRkjjXqCh93EOC3SbGCDSYd00S2FuVIfPbjBw4
	 v2gFu0WrM9QCZZSAiHVXhxd1qORp6iNCPE769H7sFCrUH/1PUF/FRYK+5qnpu7zUmvKrM
	 oIpJqBmg9kK0IgwqLLRJKuguJzvkPXQq7f3rOKEvPwO67jG/J1PP0fASTcXL8QQjq/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
	b=xWElL16AV9ITEg+DH9bLc80AUhSguxhqP7ftZEaY32tF8w5GOA0YleWnimDYv79oktuU
	 3sGBj9AlrpaOeGgj9ed8WHdY+0ldApCgdxPWPQWFtDjBIL2XCEIo7i4ImFm8AJmxjAwJ5
	 RnKvETimJ9zxYYIRcwjn/b2vIP8DP8p1sVsjeBf9grL9FpeHQgYIJwGFbQFpi0+P91AuA
	 YJv+EDAdWjOHzdS24tYEPCiipEJs/6kVXHK5nCtidW4utWGGjYPCM55vDb3PR/sTiGWaZ
	 ENkhwpc+yNWRb2SutjyP6Ae1ze8LsjvQq+2HVlqOoiohMCUBTL6I8P4J2MREWZhpaQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoIJg+jh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B563606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B563606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoIJg+jh
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso316745b3a.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 21:50:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881821; cv=none;
        d=google.com; s=arc-20260327;
        b=D+j8ExJRJKRrTlfHY9zMYLMXr6IR8oAQ5LDcUyFKaddZFKzoY4SaQaTWn8BrKL4sGh
         xUJJgVLEJijEt0G6dstuT2WrwvDGUje0AslLRz2EoWeUgf7WlbCDoYWz2oupoggEPCj8
         yV0LA6T2+OJxiddoc8yDpOZ6LnpqKQpFjcK+8f4nEy3tZPDFc9GOfl1NHIrR9HQ2P2QR
         i/YvEgK3BXOUb6V72Sa0RS8oNUrWd/jqrDZlGN2xRuuoBb9Wcej5NznT1gakQ9egnnHZ
         oTUNbRCJ1bNNXzoFG4UdrCiZwRAbtSk1EljUb8KFnG/nsHK+kabJ18yk3CRUmWxHnwTz
         zj9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        fh=SuAgWfBj1xDKlVr+cpvoUVbZBWo+Qvu3EOvcJbhXwIY=;
        b=haGEoJQ3xP5XHXPqf8/gmV3ugYtlz6rg5zHd+kt2bL5+R9pqudIH1L2Io4uNf6fT59
         ZP2G7y9JRgt5xXTaoSCyjHskgv2OsAhGZpSJdTtmrBK/Y7WUe/0BatvUgVzqe3RwCCBg
         CL1fUY2fa1aTH+qjDQkbjiWOhZfr2uBwemiN9zpTzWDbKEArYJtXBp2ec6DJw8XlMcV5
         0yIV5cKw7qKHQOO0CQsfywrn/mpGQ6sfHBe2C+mrrvrspwbs/3kMQSlvo6xjgJz/xs1g
         FfrOzxah6GoCAXyJyy0HiBhA+dpid74L5lHfgneENLUTqKD71tO1EGRcmAO33zCJDtAh
         KWyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881821; x=1797486621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        b=JoIJg+jhY2fsSoN/bgePLZJxdvltT33YdClHKxbvo3sAudVkWhinb21CKVSnbq1hrg
         LWQZm9nxF04bM+JU+rLUS4MZRIzze/GZqyGj5nm/XLjoFpAj6LB7H0jGbhFGrFrTNadJ
         NYpdwEh9fqyARY1jaR879GRMRmIQqZZU/xNDR5QA6ltiSVYPH0WQ0of2zTvUKQX9KArr
         dUZGkTgCOwcjFUWrWrpwiUb3fMFn4bO7dtOCactWJVzNY2/BKHfit0Aqf76A4IJY71NC
         XtnOX+tWFuz6zuFPE41rs3KjYC/DSl69CaQl72TH7SzA0uOT2k17C941pUw2L7yEkaDZ
         hS5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881821; x=1797486621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        b=T7eXxKgM8nDM0gtcl60/Vwg5TKsaxYYv1PGHr4O/LP0oaRn1M11k3yE4oszRP3Tn62
         PhRMQEoAsHNpuhkJFjSUJqxC6LBarjW0OX+EJVCHV4NWDYUaf5R3S+KRbyvVB2Bx49yy
         6bcJmU2Xdbz+VpdP72mGHAOsF25ipLfh/buAautZkM02kdiPFKAvevjwOgFdWdsfAi/l
         b6gQrcN7Pjoem6w4OfWfIUoGKDmbtxklDJ2xikfD4jqgV8KugNDvRAFW8It7uP3F03pd
         9+9e4KpDcyRnW9t22VKFUsTVT0cW+TClmg70NeqNiLR9TxE3MstSEtUHtULyFl619zZS
         +A5A==
X-Forwarded-Encrypted: i=1; AL+hErFvkHUq4FljVBVEBi2kEqk4O2A8DiScPc99YgsHraz77BV6g2XOwV3LvghLn8ff/+u7qmnTItoKwcoIxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUEX2+fUryBMzw8RHDf3SM0yGBUOVGZqO3d0NJ0I0T6fqJnPXX
	8cTZ3bn/c+HsyFzk3nHRovRhEu4dPpVonq/Zdx5H7Y3bsGjNtFVwFZJIf3fC4Aw7vxLO4+RkVIi
	qfT11itKGjbYI4cqkka2p+IByJnpSAsw=
X-Gm-Gg: AZFdTZc8dkutWQdCtHEkdhxAkr23RbCmqhjE2UTEmTBDtSFEsmYnjI9LWTaKJRVB4sN
	ucTw0Rahxvs0WWcHVJM/TOrCqRobANa0yb3I7IJhFHd9gy8Yalq001BqMVvp8rDobKwX0Xg0ry7
	rJkI7nG6EsZmMTnrTU9l350Cgp6RKmWLLkYLqJehOhJaopainB+uz4zZa+V+br1WbSS3/G2N93X
	QPuF47t1SrTs+Wu6CWpTwIgSjw43STvC4t8ZFUDv0wj/Fh2MyEq2XdVxQZRf07rYyH/2cUmX4R4
	lc97BILJGVdjysL8EKxzVpg/L8iUk6kPWJ49LJj6vH9ZupupPBTgBFCTIZ2Rm9VniC8FsPg1ZaN
	Jpx2xN0qWSd+Mh2SSuvOVCa4GOGRfS0hW6tcMhfWTNDwbdrsolyI1jzP/rvX1mCrap302X03Bc4
	uuDaOeQdZ2Eln4v/5f3TM9JeDQSIV8PSJ9Z6ZkJPI4AfkLcEyM
X-Received: by 2002:a17:90b:4b8c:b0:3b8:70b2:456f with SMTP id
 98e67ed59e1d1-3b89cfe9e3amr1060462a91.29.1796881821603; Wed, 09 Dec 2026
 21:50:21 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133619.1215-1-phucduc.bui@gmail.com> <affdf41a-6d96-45a9-92ae-1269930a8cd0@amd.com>
In-Reply-To: <affdf41a-6d96-45a9-92ae-1269930a8cd0@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 12:50:09 +0700
X-Gm-Features: Aa3M54orkj98Vblvlh3jt4kIkT3V2nnQC4cjqw6zm5K_GMxWUEwRHry6ggF28KQ
Message-ID: <CAABR9nEToz2c10vkWH7Gcfj9tZ0RRyBgORcL1p1QQnm1+yJLDQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/10] ASoC: amd: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mukunda,

Thanks for the review!

> Minor nit: The redundant register writes in patches 03/10 and 07/10
> can be dropped. Otherwise, the series looks good to me.
>
> Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

I'll drop those register writes in the next revision. I don't have the
hardware to verify this, so I'll follow your suggestion. :)

Best regards,
Phuc
