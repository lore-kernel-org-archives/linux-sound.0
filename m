Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306449;
	b=smwimsH6wya3z6oEKpqYAFSsbopkifYVYA6/7JrwhW8/FWKSHRuetYiTgYN2xOVuKmY/
	 8EA9Cb0ODeinbpC6ExI/1MSP2TBjlkU5WS5yO7Bl3Aqu7mUnSmFepAJ+rNUVHQU0kcP5x
	 XricSYHwNk9Kemyd2JquWKQKRhs9HemZKBhaO0WChkZrWrmhbds3VoXp3ZF+6Vzr9J4ej
	 /4MvDv3QA5tGAggvjr8v2l+pvdljKTvBmLnLUjT7sb1zwHqWMMPqyTthUKSMFerzSKbFb
	 8UyEK36w3oL7BcZUKWnXPL/c+j9ldRmPCIT7AmmIHrNxDxBpXx+6ujTK7i3V1bYvpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
	b=2tTxulA9IF1fWTxE7slOz79+gFX4ZuaL6HQ2HwBAMrnbR7aNA+LbhFuVxV66Ir1DGGnT
	 alq9SX89I7+ARHS7WeWF+LvQVQGRPDq3Y48ZUgKBZeMb6ZeKt1CicrxE1ZZmSQuKA3QNp
	 FNMmo7h/Xv8X5L1syhuwhEIPXbDO1SXHvxledL2c1Smsqmd3LiWaglAEqHbe/UcVZQ2fD
	 o8cwy3ahis0M/jxeCnkh+MXpElslBoX4sv2KAW7/0n2gHCquoeHLcl9J8/3EMS6Abv+As
	 DYFhsJD8DaiwFTFMJd6HiutN8S8b/DiILPf7wH/xXHEu4t2v9kNAMOQs2x8CBgSkLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr5e1qNQ;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31825606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 03:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31825606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr5e1qNQ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e2ec4b42so2301417b3.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 19:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306448; x=1797911248; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
        b=sr5e1qNQ0bHnC/40rSYkHrjVE0jUFgF6sqNCcIsKL43XMFO1yhskBjYCWiFesH7289
         XmaPML5VyR1yY49LtrWidfg3WavdSff7nKckNoxPP8jMYWs0L2DUSVM4z8CsblNzw5/i
         t1Cts/eQdgYy1uPmtU5Y666FN2e5SNjQRMQkFxGbP2nFKFfD7ht7oltvLW9pJhophpEH
         9Csser0h7Akm9TRR8PsqgfbYkFw+ghBeZsn7ZKt3GNnXJ0KwifybULPKpj58qs6TH4B2
         iT2wZUmWbB8ld1CMku0KeSTAdi+n12/hGpbvlvgoElAR8RJDVDmuVd9lttNbFbSsKLMc
         3E2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306448; x=1797911248;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM3/6XZJlXKPR60/SunBjbP8VTbOMnvUay/nk99wCMU=;
        b=hwGNu2GeMg0pGW8cj0FmFUNaRuzfk2XGoH5rE0BVAeqmR0BD9fMutgjcxE3+2zQAu9
         SiLumwjEg2hz56O/tYKYJqSPodYRZdMVutYv7KVAMioFpB2nAY+pTFo6Q4Wx2DZCb6C+
         buBAHcosFXIIkf9Yh96louDyjSxOqG5IdMzNoaeqIEt3vS0xiLCg2Azfwv2dmRgxacNq
         CSehtfZ8xefUbvKlXGh53tVIlSAPgGb6TVsZ8SD8UcprH4Z23yzYQMEsxfnp8Y3IhSzr
         SrpPCn+B6OYqc6aw2WOLpCgwvIHzh7OTxVglF32/GjEyhjFrTpZSazqMAYO0dm9orxOe
         k6WQ==
X-Forwarded-Encrypted: i=1; AL+hErGK+RAJbdJJ3SrKc3fBH4SHKy/lb0wKeRr8J/JxZhEthXwXERsJEoKQP3uecG6mjJ4b6ri+EILmKzZrXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRFEIaGncSzvbS5NgWM2Hwcqdiyhr/Z0zVsKmpcBq37XBNp7P8
	nphn8P1vvObYrx/oBYT4Nb5E0Key3hbTfm420FwivUFRQ+kfhbH+aIuL
X-Gm-Gg: AZFdTZcusav6Hkjsjv/+LziEsYMHZcq+LLKdyHKzCH1OIYp3Ah8ofTnqzAc2zyVtbtH
	AN3rkQ1aeJ+mlsOpbFkKmlHGrqqcjuILt1P7jPNQNLYBbtAaQXOpSPW84sTwz0B3+4wVxAnJMqE
	ySFIIIaM800PM1tQfBDeWnBTitruHHyJ44qY+1zENlDd5l5GG2flsvKf37T1B0OKtGT+yNBrA2T
	GXqajDT1Y/dBRQZDcy6QnExSTuG1QZi/f5pVM9EDWOf+lN9TU+UiDHy0U/aHBQt+QkUXJR7kTKp
	erpi+sQNwgnri8FrTlU9D18db/5k7b6bAOUdLVd8suEtObrFcUtwx1w//97fkgeGd/sK2FDIWog
	1W75lfxJsqLbo8JtBSLvZ8x6Mu0M74kQzUp09MnYJfaAT+D2Oj36W0FFhhVoR9rc5gWLbhnBmFN
	KCP5Elu1yrtonQERyvn7Pp9pR3QpJ2qNLM6va4bwnTlF8AxoK9MOu5UuNh0W1CXj8lIUVRaW1U7
	g+x3NNZvKlvQ9/erRSpJt7+HJ+TJCkwCqVwiwwIzod8pgorCrKRjzgcOESYRcO8zIh3U0ZhLqgI
	AcN7VF1gfwSXW3ytyRXw64k1uXCAl4ME8CIhA3s9uMOu2YnkkAlCFcdzERdr02d13hWSHqHS8Lk
	4o6+/I2J902RjneilxSLi39kFy2UTRIiu5pQWdHRBdO9xitANE17jX4zDtWq7HPRQHoc5Yggomj
	YwQTZZ3sA=
X-Received: by 2002:a05:690c:c50d:b0:8b3:15c2:24d3 with SMTP id 00721157ae682-8b77793f701mr47834557b3.58.1797306448144;
        Mon, 14 Dec 2026 19:47:28 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843392esm3321437b3.12.2026.12.14.19.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:47:27 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:23 -0400
From: Frank van de Pol <fvdpol@gmail.com>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: tiwai@suse.de, perex@perex.cz, corbet@lwn.net, 
	khan@linuxfoundation.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 01/13] ALSA: jockey3: Add probe skeleton for Reloop
 Jockey 3 DJ controllers
Message-ID: <o2swjh2xa2alh6p73w6fgqw6lhr2lkoqnzydqyxbs4e7cbke4f@oec4c6gs5vxz>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-2-fvdpol@gmail.com>
 <2dba1b7e-794e-4b92-a71e-dd7754ba65c0@infradead.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2dba1b7e-794e-4b92-a71e-dd7754ba65c0@infradead.org>

On Mon, Dec 14, 2026 at 02:10:53PM -0800, Randy Dunlap wrote:
> 
> 
> On 12/14/26 10:20 AM, Frank van de Pol wrote:
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 80912177a33aa..7e746de948e27 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -23698,6 +23698,13 @@ F:	Documentation/filesystems/relay.rst
> >  F:	include/linux/relay.h
> >  F:	kernel/relay.c
> >  
> > +RELOOP JOCKEY 3 DJ CONTROLLER DRIVER
> > +M:	Frank van de Pol <fvdpol@gmail.com>
> > +L:	linux-sound@vger.kernel.org
> > +S:	Maintained
> > +W:	https://github.com/fvdpol/alsa-jockey3
> > +F:	sound/usb/jockey3/
> > +
> >  REGISTER MAP ABSTRACTION
> >  M:	Mark Brown <broonie@kernel.org>
> >  L:	linux-kernel@vger.kernel.org
> 
> sigh. That entry is not in alphabetical order, but then the one above
> it is not either. :(

Ouch, sorry about that; placed it next to RELAY, but didn't notice that
RELAY itself is out of order already.  
Fixed for v7: it now goes between REGISTER MAP ABSTRACTION and REMOTE
PROCESSOR.

Thanks, Frank
