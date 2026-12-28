Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=QX4uSQp8EFGYHG1UFAhwll5bG/2y4OH/tLfS4Bk8Zh0OVxQTXtV6QBnT0R6WDwsF3VWP
	 YKsT15NknxCSWZNmCxT4W5izALTnzlkGKvojwZnnHgNN7sy+Fc9Vuo48Bz1sHzSGy8mte
	 6ViVg+GXhsRC94KAFzOXGrkorilq6CVkDpMIQ01lcYEbXRNAHsWtdaqmbGfNbe79LG67M
	 zznxZC67oAn9CLuFMv+pZoOeAoSs1pkx2dej7g76DB6y71zDmNH1k/5EhEKhoLFaF1AHp
	 mGeO5y5hSd7pYzbr9uZUNwyz3H+4MncDv0vLt6uHBIwCkL08NU7xnxiEJtoIQUQblYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=IjIHt3SHuIqnghVMMt2ONLpW+fEluJMTyLwh3Cy5luoc2tlckb6D+idkyeoCDd0TCynZ
	 2OzabiD5Cpyk8rttK/wDOm+FM4A4wXk9pk7A57BvAsFVtt5hpaN4ZdBgXGSj8HZNS60kj
	 cKpjGR48+cgC0cRS87D4fat6RwvyVI+sUK+tqOnQZNGjg9Q85pJCwTcdLPi7BG7VITuh0
	 9GaVSaexawAIgXHVUWwQAVt3DLU+PGKH4oiRDeEa7QlKZUeGZG2mGgQE7/Cv7D5mHniwT
	 HTNOVdG5n66mTMMGYvup95JRto0QlR2L+apfBhLGBI3Dpi0sLJ7E91nQ7i1spflP1jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EBA606A689
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EBA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681fc996204so4163274d50.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=LPNoG/Bir5WS3XLItzSouEdnlIrk73BB/xh3Bowgc3L//fb0GVavZD+VPZyFtznuXU
         Mo7Wxh4hC1r3iDFp4w5aRbPzt2kT1GKZPg1r8wGOEJJZRy0ggn6U2zRyHEn5q7RAzRwA
         JXkNl+lUWa6cPYbemcmbhEBgoY7iFAKnCWE0wm3XSNf4IfntXoLL5qJFWXCpOuFVDQb7
         8xy2D3Es39o2YCGoWZM59JbSWOhFmbEVHKCvVbeBwEU/8Pgjq9BgLUkqMh/D6tdsl5YE
         adWc3MkKehBAgXHxUo7P6ROckVp2SuQqrIJOO9P09qgVWwF+iVJXxPa/lPgziUDdFzDF
         nc3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=Ia4We/ADIi+Na595F4zagSWclrtjHKQ0rYYAqQV8CB4=;
        b=pSFwvl8tHCLmqyZ/KtXVHkW4y2wCMuO+aGUePd0tq41UJDdJljVAvIx9P1KbkXLH2h
         V871pOTQVCGxqfov97MZSZq41t8s1cgQS35TuQWLlCD8MwwPPG7SjclXx/lKiyFeWway
         +hNIwqGzmOicfYAMJAlvCQbFgpHLRLUy2BAPmjgtVZaN4XBmRdwghwe4g7B9Ko83dSe/
         QecWLU6C4Qtk+FORMnvFhPxWoOaLMA16pMN4XiwI9A6Ly/BARPm2fQysMkZEqN0wrxmK
         vwhlo4FHjs//iIDS5gOcCe9IkO6BXrnGlpyQsfyJ+7pG2hh87NJ5oEnNgDyQH1nHVp1i
         egRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=1KufcUCLFJFiUZO0+rRIpmAj4MbYvSAImP13UbbEOLnSIH204+sVkNQGBmZw2CtTTM
         OCtOpqHLtv0yXoHlrxnU7zHpS8jyfb4K83v3ZpAHRotuo5MTRZfFguhzGI4+78CUo1Rp
         KtBhuGhW2WDPvqsqPL68dSnI8VUL2S5evh9E5DNSz2e3WMSffhySu5wDWCHn1zViWKEn
         t2zx2dHwqslASbxI6gLsQCHFUssLXK8Cv0QVK3ptJy51JA/7CZloi+PBu7izo5WpY2Fq
         wNhGqUojSKqT9opWk9rIHKQMuHnbAZ2mHnzAsEnG0TDtDWEKQ/bA1YwzZ0GR0EX9dbHG
         cCBg==
X-Forwarded-Encrypted: i=1; AL+hErEMCl8SfDdaD/7Y6oBDMlb8/LBvuiYXKx7U1p+Iad/czgeVdC7HhM8AgeuOt7olgCZzZuuUI41/4pXR/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfTiQ/3PlWFy06L4T7etJOugOInulTzJvB/h5aX2k+KO6BMsBC
	Ko+oGeRM89TV2aE3ykuSG37wyLepORutNGjJTUOAtdRQUiPhS3hvW3lXh8lCOIRoprqWCVxdlwl
	JZmFM4lEH9kEOxljlPX4A3GATbEOy8DI=
X-Gm-Gg: AZFdTZfNB7B7Y0g6aivFUXDT7lZSaoNQIUHolWWHl/pP1TI7Uk9JLSp5zpdci0DZfHT
	dMOsh/kTGZVs503v7ZpV107Lrx7fctmHbGygM2rbJCItEN/goJ2xqyNZ44LNO3sfwSnxc15YwRG
	WLl1RrMywfH6mFn7+Us71hTLEDGtIGiY6cDNd5A2G9kJIDD//WcP6IU4aU1t6u8yU5c1TQtatsW
	kC9hkJKoHS0ewG7a2ZlY+NsQJj/jhWuzoUMHBz/9SaaRGgHAgqlSBl7F+l5T43v0Z2D14qpuR6X
	1BmaRLmfdldgUxgei+zHAPKLcYiWZ0h/fGazDXaxG9R2eNyXrt78uUSR4GYHggnwgHsxIRasd0L
	mXg6HQZ/cv00zy0dNdJ5XeemgLjTwFP1wGR5omPBXWKFhXd2OasdquPMBT3q7Rc+oz0vVWXULf/
	zfAAh5d7V4nauvPj6FzXv2ZGwuITFBXhCB2OoheTj9d8SpinReYZLjHTsSwBcdWGXMx+dNDwNmO
	biHoYrPC3Guk8ZPl97EiugCqYj1tcjGtUhB/YNRyBOg0XlE6Pmpbk/Jukdld6y8WeRd7Mj9qXXT
	JybcmZtt93kZ+zKOkg==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
