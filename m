Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798250026;
	b=3bh8ptA9annw8YCFNh68e7w94d1ZGuyeV8zOPrQtwnmmBVwzXxbFvwE8s4aLCuFbW9NR
	 N/3RBU4BoFx1uUxQUzomqbsWOeDgrVZR2uRdFTSjG3FiIDOMCuGf2oRnwrAC7ljvVHqzq
	 1utkOZH9vmVP/KwUG10+g2/ratjopPbhsFtpqDZpiHqzcFCBYX773jlzk7FUqSAL8EINW
	 4Rvp907uLfQ7EXhN+a7Pmb/InuVDkkrLN0owNhh/GXwDTcEchrjYOLHKLe9zMHZfIDDjC
	 GafUa3AwGCiWxM4XGKNRgHRd8tGmFH9FRunwhEeBB1ZP7Ct0YfofGb6yZ8j76TnkqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798250026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
	b=MJ7POkN/uyKzquRCF0zxfNMHPiJ0ssxCsQJOePLCR0OaNvIUoRhivRofBnWvBTBaJVga
	 ijLlZ9fICle5bn+uGh3ZbC7vRJOkkJ7Wx4oKBkGOO2ZIsttH3o7L7MyfwZpNmNgOgjBiC
	 WGr2My7fS+L3QslbCRkcU25iIfYZFN9lDR9Y83pmWNx6WlcljAuWHoPIJljVlA02ROam8
	 2fXhxXXdRedkkq4IBW1JcD87ORs8HUi5CgsyJDYLRWIrNm169J4axYG3+m5XT58+lTK/M
	 zOyDknwhn/ZTP0/zcMKMteu+g3BHRwt0/e2LTDYCbrKWfftQ1nNG1gc4EZxp+mA7OGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv0rhvY4;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0893D606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 01:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0893D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv0rhvY4
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so164027c88.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 17:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798250025; x=1798854825; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
        b=dv0rhvY4yVEl+elS0EU6VleZbvbDlZ8emmHelbt+Uw2kgSEhvWGpiwSFBwNoozbM6c
         P5fbh7YCVnumdhX85MzBQeGtnH06cfD0uQsH6E1Y910xmLHudtPWDZ71cpis5vZRn0yv
         YiKoLdepgkptvGLE1UhacEnZXHbPd6Sl+cxAuXy9rgcYaAS7BPIZnfowmaFzmrEwTUmj
         x7ovW3k5sQpR+hxacBpSDS+SVrFnej2MlNA5GIxituLXxPRbO0+ErJ/S3wINTTZC3O7x
         QZ7dSAFkgjejaQzK5zSldFX3FvwBXxJkAIeJfBuIpMpu5mop+uEbzQx7WUcpjj+LNMZK
         5Yww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798250025; x=1798854825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIbEOnG5tPi9XzRlki/A52NbQBUJjaZYuctDGfo2OJk=;
        b=n2oBbIalBXiOoUIqgcdU4s7gvNMtoAM5JSVnmj1Fey6fqoKhdRJLLsQwKFcHNiuZhV
         cNFNrVtNbTKE05nQFEQ9rnw8rAyCLP1wI5LEz6YX54C2mRNjx3mAw0yeLt6n2IX3nktd
         F5UqGOXgePLiCHD33rEzkU0Fgc6cqGpugZe2RL5e+eY/L3rJWuu8EamkBKFPhyJRG5+e
         CBkFSMIqCe/ksyMuiKWB5N/CrSfJsCg2OiM5WgmtnwKZ5sRaQAfBNKk3tNR7ZM3y0lV3
         n7ogqTwX+t8Zq64ZD3RvVzVF06qdi0FaksHOAwxM+hqqynfdcI6tklPqkUf6B1P4pDCT
         32nA==
X-Forwarded-Encrypted: i=1; AL+hErEoWFL8Kvi2Tp6a+gU62oEUaQwZ+y0amdv7C7stJyOZ1LUl3saPgNcDpaN4qjqtFDFu7bEYcghcdRLmIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHrWfOCZMuZG9YeXf2OiJ4vUN4LvEJdUl3MIizB+QDlBAUnlMe
	E5278oEWXfpy0rPbpINSXD0k5vu/l+5ATGZWs47DbqDMo330jiqHz6S4
X-Gm-Gg: AZFdTZcl5s8XG94iU+76qUDLOtkakYvkXTQ4ig5yluiEiby5jFhZ/wg+wBVw8QxoPU5
	WbjWBI9LUP94fHmW/a789L34/EUZ0P86b8kHPLO1IaR/8DDcy/AeOkEWjW9IU7QnOuZlL0t9YBR
	zWDQuKVPNybuL2hiqZDA/zBzzx+gfdO6cCO7iTbRBU48z7D2lMNLNr73GaMu1AEw6CEw05csSqZ
	4eQknLFGD9n/9K+G85MlMenmlFedtLCkO/OxP7t3dtINM5JLbfnKGkbFKwFoeVhAjPEnpN2RYH7
	n/hoZNJIb4s2Mr3ooofvlBPmHxJ1hxPRxXUxG+mhvCUxvBRvIVrJbn36UoHPO0mu9DaQv6saWhu
	EXorp5cvdACd4KP+acbhZstUA+LP4uJSzj8wLqqArA5gwUnukgP/zYrsJva3Tsjq2JR1KTDL0qy
	jLuMx+0Y3hbD/lE+z0kq2urbZlAT4TnYytmYXh4WMPs2MLoCPcdfOphoL5UjxEZc/xVSlzGEiEX
	It04A/6hdYml0h8VmuXdNuSr2HhqCRrU4O1dNJw0Mkt2C0fS9Jr11zpniGJnPFAc2OANzEh3CAt
	lEOP9Gj+Zr61VSlgxhM5qFmBxAQZBHYVgF7VKIlDWrQgw7ONPhLUiqQzXbIaUv0Kgk+weGz3Ke6
	YaPuYXNXx1Bm8KIc=
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr12226421c88.31.1798250024883;
        Fri, 25 Dec 2026 17:53:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60731170c88.12.2026.12.25.17.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:53:44 -0800 (PST)
Date: Fri, 25 Dec 2026 17:53:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org, lgirdwood@gmail.com, 
	perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com, 
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
	pierre-louis.bossart@linux.dev, jekhor@gmail.com, oder_chiou@realtek.com, linusw@kernel.org, 
	brgl@kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v13 00/10] ASoC: Yoga Book headset buttons and GPIO
 handling
Message-ID: <ay8dtkVx5WH9_qut@google.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>

On Sat, Dec 26, 2026 at 01:13:31AM +0100, Maurizio Casciano wrote:
> The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
> TS3A227E headset buttons. Restore button detection after a headset
> swap during suspend and restore the amplifier outputs after codec
> reset. The companion platform series instantiates the detector.
> https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/
> 
> This series supersedes v12.
> https://lore.kernel.org/r/20261225223707.128843-1-mauriziocasciano7@gmail.com/
> 
> Changes since v12
> 
> Patches 3 and 7 changed.
> 
> - Disconnect detectors before their jacks, including replacement
>   jacks created after the detector. Check the current bind state
>   on each readiness test.
> 
> - Halt the DSP CPU before removing power. Recheck the loading
>   state across both SPI lock handoffs and start the CPU only
>   after a successful firmware transfer.
> - Complete deferred bias shutdown before replaying the cache.
> - Notify headset users on cache restoration. The headset path
>   reserves bias and cannot start DSP hotword capture.
> 
> Built the affected objects at each step on sound/for-next with
> W=1 and Sparse on x86. Cross-built the core and codec objects on
> ARM and arm64. QEMU covered jack registration and power changes.
> Separate tests with mocked transfers covered jack
> recovery, failed bias writes, DSP cleanup and amplifier failures.
> 
> Tested the revised switch and codec on a YB1-X91L running Linux 7.4 with
> SOF. Two silent s2idle cycles with the jack empty completed
> successfully. All three amplifier enables stayed low at the
> post-resume checks. With a JBL headset connected, microphone
> detection survived s2idle. Each play/pause press before and
> after suspend produced one press and release. Insertion and
> normal removal produced no extra key events. These tests used
> no audio playback or capture.
> 
> During earlier partial withdrawal tests the TS3A227E sometimes
> reported key 4 before removal. Replaying all three traces with
> both the base and v13 IRQ handlers produced volume-down followed
> by release. This series preserves that mapping.
> 
> SPI hotword operation and legacy SST were not tested on hardware.
> 
> Sashiko reported issues in v12. OpenAI Codex assisted with analysis,
> implementation, tests and patch descriptions.

Maybe you could have Codex do independent analysis of the series instead
of endless bounces through Sashiko? You can look into setting up
https://github.com/masoncl/review-prompts to get better review results.

Thanks.

-- 
Dmitry
