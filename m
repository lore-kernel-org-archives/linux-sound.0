Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559504;
	b=lcIHJX3mt8rNF9D0IcnKe9mP3BnDIfxYo7Rzdruh6pyIbETEK4IWj0e6eZDmBu6ofi6R
	 SCNmT4awLnxTjxSnzxbBIBMrCEOOkrGc0NKz1HcaGl8OxXKgo2ozRr72DCd7zk2LwqVd7
	 q9YB3X16by4gSEeV+F0N9+Ju6bWWqAJMY/xW6i1ywZMNMrxnDVEgFRMlQvT2XIambrnJY
	 hXmPuP5qG4pCEQbPW1+36+aKl2V2hp8k7j/GNG0+Kd8xU3LklPP3qIFjPp8tExSCMfNGb
	 X1lNOcQh/bbciK1zbK7JKJqjOwi0KA4Fs6v+sb3rRrqOSDno/3oy1xyd5RdQavtSvSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
	b=RlMxnWSpe6alh7yGiwkKGGv1AJTF6UWDPcNKaCK7JCVrzNsq47cRMd/VSpV93mzijFQq
	 5+4pw8DR2G6+Xw7qLx99DIyM/gxIuRuCDhDbQdBzk1n+Xb/TStE3mGlOS1sQokDTHu0i0
	 76OSIU6jhj4FWrCltviP3QKPB9wY0sFnvLo3AUKdWwK9JFJ7S1RsTD2enwZhdtGB/EHGV
	 J7WO0MWCZg6OXeaOzRx/uCh5SG+QUmi7AoHOTLZZRcNcacwW3CjnmGouohMk9HhU4oOyn
	 ESImxARwNpQVDTezXXjGjvZ57FKH5cG/SU20I4J61+z7Qugh71MW+mvesOR0yyR1hxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0E1606A326
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 12:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0E1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso1839975e87.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 04:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559503; cv=none;
        d=google.com; s=arc-20260327;
        b=TkYVyMAsl2OAEXwB6SlWl57Gfxux/HmdESeyt4yxErh9yc2F9PqIPpNeT3yNRh/uXY
         kBblMJhG35Ts9MBRYwDMgq+6k0LYlL7ESs//4svdGuZpCOkp1P4UxBddx7ZZwmDQ17GP
         goOqL0nPyBx/Ty0lhkR1S9QwQcVjEmUx7OUsFXg6p9HP0L4mT20ps/xz/vTwh7HHqfdN
         gehJAgrJEftjUJ3QeoP7ThsxO8Jrbn4q8FFXuZpUsVlHM4I12X7VxTR47In4WiyphVYV
         rhKY+zsML2AwsBcGEhY5TIu3CV4te+n9rEmQZyojoPIlUctKnii+tD+OZSg3JpV+V1y2
         yiMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        fh=vULBxyWMl8K7ypkQZ3Vx+a7MautcaNyfsEOGWccH82I=;
        b=RnYkkhc+gxbqXllzoGHexMbsznrr9qQ/5zF9EFC3vwkZp4Rg8UODFeHpJTHnAtwKF6
         DmaBc3WTqWFq3ZdN9UraoXqssenjkjkB7lnqTwhUO/0WxiAVTI1HMvW3YeyiGLH9u1Cz
         bn3xRTLjW7BX+6nO/ft89dkq1Yeu6t2YII9KKkh8XX8JN7em12U+IUrWuIgfaIv+c9+5
         JUjAH0/Qsp8TPZSKhGtX5QF0YwJVWI+gv4hNhJf+lHtPNwm7JLDDFX1gA3xpzezhcySt
         GE9hGiBdR7OTp5h/1KEkPKvE13xbMs8a2MjJfdRHZRuIbJaWcnWWjWy6aIcdu5Jnf4mY
         +j2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559503; x=1797164303; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=Ggdnbb6xPXU8bCAPhJuDQkbrJS07+96oYDF/+0MON/vQn/O+PxQHuKrajVFRtTq1le
         BNeCtAA7AutQy1wn9BJHCmDpLck063qnWhi4aW34AJ9bCzC4FWBUFIZZ0i5M7VEtxpmH
         BB8DHfyBil8eJ9DfefpnBNp0YccsXsa1l1NJpVD24diKtri4QJ7bLDPcEq+wA8X59gSe
         +hA0M8o5llvx1tx2ETflvomT1Rqu0+YZO4Kpy/IskWf/HHXWi1J+n5OM3tLY5i6wLNWz
         3psxhDA7lXuFP05dS+5sHZw7WeAeTT5LCPHNSB9fCXKlJm6nHUVd0IKUQqfvyQyboIgc
         VGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559503; x=1797164303;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=JXSLppGa/gGGLmKnCbU6M1AsNTJaVcxcEjcjW71wHflhIyH8PBFOpBl6lei5hIv2jH
         97n3QZsv7yag+RpWDq0v6Xdxy2phG/4lQ2RLpDJ8d/HgdAUs6tK9O+122NqioKaHtNKA
         5aRE/FDxjas46RHiqC1r+EC/IirXHXUFj1qWDoFKJ4GcrQ9mGrxIBnJ56+FgTwtlj28f
         v8sb9e4Zb98wF2X15uWMYUVg2b8QBx/so/nsZf4xlbS8p1AXRQbTFwnYJ9wvjHsuzeoj
         ntKTGtNnsiCxPqogxSXlzyYn/Z4vtSTSGf3phRXJyvy6yid99DxcHokor9EeyeLdeNO4
         sOfg==
X-Forwarded-Encrypted: i=1; AL+hErGh+7p2q6lqx+w6I2m1texE28YBZpBm5LyiAuj7z/xrIka0j4oJPKZ5VZXhExr/VRjRlkHIsTbdLmUIEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrg4x3TljpTk4tCgptZzwlWB13rYCPfxqxdCc0Wv/o5DNW9Vcv
	RmviEYM1OrFKvTFBGlEhtDYulo3pPl/B6xCZ0pbMkkPsczxASX3dXzLXrX4AvR20wj6EMbrZHBz
	kUnQFgXuw45ARHaxomjqUxuh6Mq5yH4A=
X-Gm-Gg: AZFdTZc4VncMfET5yUa+DNVZKQEGhLvyVxlCb2BHJ/ng4aFf7vJgNDMuu0QGf3vnaWy
	Qn+6bfC7jw7iwsqG1wkwtWijteqrzAvl/tl4EkDp+e2AS60q7JpDGTdfo592Y9d/R2LEuNZDU7v
	BzH31NgLytvO6U71m2fbnjUNnfwlYwBAlWiee6sjqwyRnmB+JB7kkInb17ind5xvIW4tn9oImTg
	gkyiUhwhuzA3WBnXu/BI0/zRi87pGIuUdD0TdKtiHXaGXvDmqtadvF1CCTMhq+D7NMQ7s1zd+VA
	KsOmvjC6IsYqvXmBTGl8HzaGQv9plMUr1owil3W0BMTU7TeVBBEtWs0ATbG1UFPhs+N/0YWp3OQ
	PGw8IENcFqTHaF8s+CdApwBQg7AjUPmmQLFU=
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c3861e7c86mr1664973e87.66.1796559502580; Sun, 06 Dec 2026
 04:18:22 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-2-499917221d04@gmail.com> <axE_q4lxaX2PxV8U@ashevche-desk.local>
In-Reply-To: <axE_q4lxaX2PxV8U@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:18:11 +0000
X-Gm-Features: Aa3M54q1SxyxN6A1m-MZfjUf408Qfc35m2NymCANHQGpDDswvx4oCqkO3czF7dM
Message-ID: <CAJsKa+4-mNxO883fph1qJ9xPUKDDQ_NGdwEZBYg5oqay6RYAZA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:09, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> s/are/will be/ ?
...
> I believe I asked for a blank line here and split of the AND operator to make
> it look like the above.

Both done for v4, thanks.

Best regards,
Raffaele
