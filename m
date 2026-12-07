Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679611;
	b=MZIO1ywy5iog5wHkPtIP4jCgjy07fXOdbvV2rWjWndykTLWxO1+1eJO34PmfZJU9tdK1
	 EF0EUYVEgUj511Kx6aud/cwx1AxyLhMUKuO/oHdrrFnBX1Qw6KZlaFT5oOt4+6/q6RKO2
	 /3F2BgRYRffAaa90fJsrz2UKp7MAZNNCpvY54fY20oY4NM4YCDP57yVaaYuEYxpGkRHup
	 HVEfhYV+xcv9CjV6nFv5GIsyQV8pX2itU3YiTu5eLCbKHdgGg5y7qBagm1Q4ulAcKQWGN
	 vFF6nCKG1At0YEokP/MUff/dO2l4emXg79yzDljdL4a7cKfnt8IRaQXPXXISBFGTzQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
	b=sFYcvZty3nApJULbaemxZdyvkzPWHb7C5qnry1sW40s+OxKoA9duFUYMyD1P80QAlbyh
	 hVImOdnUNCfHk81M0mIlXkDmnrBaNfh+bWnyUfmL9AF/Uo/9+LVA5W7ZV/XzcQMZztGqV
	 EqHpUbNSKa8gJHsPwAYgjV3mvrjCCzFjsGyOx2hw6PRXp/39GjoUk3+y1BGKvYpVqgLt8
	 qJVuGAr0cXQ0ir/kijnHer+izKLTFs87GuNSmsplSYNB+iHKqOjPSbwOuo3GcEFu94hF2
	 29Gky30y3OGPGg+NBcdwBqXeEhhkZEJRd/UE3z3LZimBmHAoGWeAizFPAxypIdvTIJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBZkX1Lx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7294E606A33B
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 21:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7294E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBZkX1Lx
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso959149b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 13:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679611; cv=none;
        d=google.com; s=arc-20260327;
        b=R+ezlzLDlO7vfDOX0+TVOrlYF6YGwfUr7E8QgnMo0YYGodumxBUAbaeR8pQo3fQxH1
         HSB2EMqgE3NrPz7WfqhxBCEte2btz8FVA8RhK1cGC+HFNGCpBXwyOp5I/mYAMNQl+lz6
         wsUBiLY8a93KsAQ0ybgXQn7oXCDkUJCZoqgcdeCNWmQcuc2+es5TSS/cgRVieIu9j44a
         pOhkxSWaIjv/kPP/3AQS/nl629ovE7ZaqMrwFtLdPJXUJ1itgK0/PPUSe4GOg16vW/OF
         MawB/f8uFle/LKhBHyBLBSxVIr+/TNNj6kBh7Az9HedG/zWCDoruZ1w3Rf84v0g7fPSL
         QcBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=FOhGldlM3Kk8ZMBv5tN6bY+4FiSn3FEbjCKReJTXVeI0TSyfQ7mzNa2pA78V4mtWVz
         hqRAHpfr3TxVG13MRdP0zhOCJULBoYr4cjZ966gnOQDatElRo4Lf5QW54Wvqsv30xQAb
         roBCRM+13co9Hp5LirBW9kbowpStRyA/MsTlz9X+hOv3HVENW55x6hFrZ7vAUBh4Meew
         VdIdg7fF/0IB8yTRyHNus6xc736aGAcK6cRO2iyc86kKwmDrLuc3nuAhRcZ23Cy8srfd
         bGuVocwXGe2IYiZ/XaCcMp9wPfK2EtIogEtJa2cwrrtQ23Iyf9F8qNgVntm+S2qHQbet
         CKqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679611; x=1797284411; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        b=lBZkX1Lx/T0erYNbmTpQeFKcWzL5F+flIc/AVg7hds61LY4uy8Wvq3H+Oa86a2iGWc
         oJ5dG5AO4dX2xeR082xQClSApwt9LizyJO9KKifXmeOH9B1j8xH2nYvRwGepob60zI3R
         3dMFt8DaQxfk/SHl/3qD8f6iIUKlv3H7G4IhWCw2LK6jlwaeDK/zXQBjOLR08QDMLAzq
         O9ruIDrVCI68LSEVTr1zVlRpQzCd/ipL9N4OLh+FW1oUHCDZu+hAoBLiJwKz17dajGpq
         5mcOj+ear6Wr2kTPlwXMKr8KKiAqoxL++teJOpVDiqrHpDF1ujpJZ8O+ty4bvt01n/oF
         tiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679611; x=1797284411;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XixtQjGHa5S5CbdJudPvWtxaKu3rw9ORf79RFSxBBUU=;
        b=mn0/qMRsIFuW/YvHIrmHQA+k+iE1itZm6Leqt8jKjEz6aJaAEBANCnHI2RpYmuF44e
         V8msh90hZtnM0vnsPZx8L0shh7VY+jp0PYz/RLaQ88oP36eL/dtpF6ZvD70g/mgEKjF/
         sUiWtjgadL3aWDz+caBG5JSUsIKxk/lFwayGO9F8Eo5LTABo1AT6fKd/bbWJeKOKBvI/
         uCYTy7bWnyY3XzKjQg8SkdTmPqj2vTQS/bjILvO4vJKEHCfV+FtSNV0mURdK5Ss2jPtI
         wN1R5OuKuWwzCf+aihXwATZH2GmNk+3QmjrRqfOWRTBV09qIezLNmSF7t0/l+1dHwIRv
         babw==
X-Gm-Message-State: AB4q+uGJyhwFBvw+Uf1VorYB44laJtHsf2bVyQULmZT+TIvZ5KWUA0kh
	kmkCd/Glw87jQ0I1jb4LhtuKdyHDILVUFoJ5Bu4yAXqYkCDbkMPgzZGzVjZgc8LV3n8sg5lMAMH
	Bvbh6WZEN0KwrL9w+KFyanxDfGODtBZybccrI
X-Gm-Gg: AZFdTZfe/II5RGRBwzxXwcGuIeSQX6dAn8hF/AvKC/qvcyy7OaDmnTH8/bDfA7VzGJV
	mntYlYUrGVrDSOW+p2NliFDzuRoYZ1/Xob8+7+MkSR8OE6zdi50ybiz0YK2tvTZW9ramuB1XRGW
	HTgBbW8FbUHN9cj8gya9sndxa8rVjEem1vc8hxKn/bJhQvYVkDtsBHdV3xAqeSOj4KLuxsG8fG3
	yDAMEsBT6UBWLI9BOm/TosB66eULWuYhcfR5RU+6+qh4A20JmrJIEVxRwatx7XEWfMKJt8gWQdw
	6HOl7o6LHy/RaGL9ZhSUxfqYAPEN+Bb/2nZdb1zqgW1hUYtlpZQPlrM1ZMwynZIn5V+diu8oJEN
	yGBot98amaTI2wV2bKfCZDre9nEscb89tGdVZt4sZP2dzcuJiWTWkWS2Q0nvTAUeM4nsf5kqqE+
	e1jdMnef/Md50CKAeVfRhQLctqT9skPoZYOlT/ophmvtiKTmhw53uD3Zxee2Cytlslq7jfWUQBS
	4L58QSc01s=
X-Received: by 2002:aa7:9062:0:b0:8e3:8263:7cd7 with SMTP id
 d2e1a72fcca58-8e38272ff26mr1114053b3a.15.1796679610660; Mon, 07 Dec 2026
 13:40:10 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-5-phucduc.bui@gmail.com> <sashiko-outbox-253958@kernel.org>
In-Reply-To: <sashiko-outbox-253958@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:39:58 +0700
X-Gm-Features: Aa3M54oWV8F9a8hTSSkU2j6_kQJqXMjayKdVnWms3rCLCNqpv4gDEr-cO-4OFek
Message-ID: <CAABR9nHqi5ht8vx_Q1cnJFuQFdDE+8AaVZPeLQyrkF25sete1w@mail.gmail.com>
Subject: Re: [PATCH 4/5] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can this cause a double regulator_bulk_disable() on driver unbind?
>
> da7213_i2c_probe() enables da7213->supplies and registers da7213_power_off()
> earlier via devm_add_action_or_reset().  Because devm_pm_runtime_enable()
> registers pm_runtime_disable_action() after it, devres teardown runs
> pm_runtime_disable_action() first.
>
> Unlike a bare pm_runtime_disable(), pm_runtime_disable_action() calls
> pm_runtime_dont_use_autosuspend() while runtime PM is still enabled.  That
> triggers update_autosuspend() -> rpm_idle() -> rpm_suspend(), synchronously
> invoking da7213_runtime_suspend() and disabling da7213->supplies.
>
> da7213_power_off() then runs immediately afterward and calls
> regulator_bulk_disable() a second time, hitting the unbalanced-disable
> warning in _regulator_disable() for both supplies.
>
> To use devm_pm_runtime_enable() safely, da7213_power_off() would need to
> skip disabling when the device is already runtime-suspended, while still
> disabling the supplies on early probe failures before
> pm_runtime_set_active().
>

Thanks. This double disable already exists without devm_pm_runtime_enable():
if the device autosuspends before unbind, runtime_suspend disables the
supplies, pm_runtime_disable() doesn't resume, and da7213_power_off()
disables them again.

I'll fix it first in a separate patch: call pm_runtime_set_active() right
after enabling the supplies, and skip regulator_bulk_disable() in
da7213_power_off() if the device is runtime suspended.
