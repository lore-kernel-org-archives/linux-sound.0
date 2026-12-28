Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=Z06IGlU9fKMVinEXt5Hmf+Z93c+ZcAr7OzzOxd7Td5GmAqnW4f2YrbqFRxEzs21xxVB0
	 G9cQo1eMjBqXaWrXDrhpZBtiBnTJgMqKi8HP1pa5TURwmtEvKgsMUHkTpsEQHpc+AJRhD
	 XAvfJ7kQ8xBMPPNY9v34VS7YjXmRBha4r5gOLl0cLthPLCO432Uj1ORA3QTX5jhB65ZXm
	 xKxti2OFMSr7I+wmMgko1T0/4YywqxsoaV3N9VOxJZ4C4rOfQ2mrm42nkW1AnFoip0yhJ
	 NhSqszjuHmkm/OUUSr7frsGDEhTxYmwN8kp6Tra60emcjNmNIbbND5qaR+mhmeKoL1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=H+k1De4HC+h5MJNqcf9UfOr67b9Xj6HFmO8+RehANBurZBc4rJabpgWWNgeMNeNAuF4M
	 1eQiY3iH+ZXMg96cs538zOvkRgvWohmvsfo0oMYc5N+QkvFKhpsAFKwFnZNE+xAw5ymqb
	 4HNa8plsYzZ7UNkUr4chus3BynpAiuc4/RmiQIjgAUf6YMU7dcZ4yXzThZHLr14okhYFy
	 cEqAiDAMP6Aoqaj10wOX/XFgUXWUiHwvd0990ReZ75xRKo5IjianwalLuvsV0YKQUI14v
	 tortgBsh0b3FYMJIYOSqZN9fQRsmJ6+gddGecV+KSoGw9AWrkn9xW0zKtmWg2GMVCRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE7C606A687
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE7C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b922b10020so41740307b3.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=helTyi7WY3PElL8iAitaRLmK8HL2dv2WxgSNIZmvC7Z96MuFxpUx/hoEfLBNyRU5DM
         R6+qcuOUD4/DkfGTDzZiISsXKPFsrG9+JiQM0LagT2gQdW+gi2dJuX7ESfhWwVhc2lS0
         /0F4iYqr/VHhDteydGMugsNdZRb5kyAECVz0BmIQTsJuWu/MP1CTxBHIrcAxieKFoBc7
         kdcsxf5LG2zd0wh/DhF07d3tO8xu1BtszrbNWWfwi/27KBRSHHeYXfRHhsjPDJN0dw4b
         0WQYuJBuYlKZJ0Q7Y+qezA5p/jLjQDadpohpiTYUrLZrMGqPN0ppQYqiErMLTbckKnLb
         p+VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=0K4f3RbJgR8CRE5YFa+ubS4t7LC5nkArLFzfKHn48QE=;
        b=SQtmfX8cS5x5T3jQr/N1tmG5cn6nYu07z/XtQqdNk0eQk8A+CLse2/NCvXB6btnG7x
         nTDVuWkvA7tpKDSLimC5Tlnt4T1EO5Zp0n1Sbw1s3RCPlpgADDFC/ihzMr8h0ZmMgqNi
         RfvLceBKhJPeF3oRVsM4kpV2ua/m1i2jwOlHlh303rA6sxLHdwjkOn7D50q1agAU7pr8
         zWURrqnh2TQ+jl+P9QlErsU0I9p1MjmO0h+m32auEfB0j/1VHuLuTwQRQOxsr0btBceJ
         PSAF2znK8ktm8Zp4AL8QQpewGNKo+7Id8R5c5oGFN9LCTj2r85ETJfV6liBsC472txC0
         gqKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=khn6QEUWY5sdKUWte8klWt8IKUzCB82K+UPu2Ou3c9TJRc0dbhEaaepbpfnGqkfimy
         Jr/zqsXZBW317d4gq+ghQNNAk9CPXd6uUAO8Eeaq2W6nfbv5c0v4q3ykm53eZobc7EwO
         w9uF7PUu6nlpT5zfj7Pu1I6n1k5N4wm4FVHSmokZ3hgAnanvOROh6G9WFrMZFQioiRB7
         IcUbo7IKYwn1RugbJns8V+Orajgw4W8sJiw5iTU63vrTjsBU/VLd9MGIgQUp03yVMi0A
         rNbfaDQnzOjcd5K3fTbf+XmqD611i5rutGBdYrqiiRPTVwbCDtBXnL+Hnu6hR8ZTlRts
         NE8Q==
X-Forwarded-Encrypted: i=1; AL+hErGDn0f8Stu2EXTC3x1PaYVrq+32UeVsAEVF9e6co5WWcnGpcUoijVNUv8a1X7RrgKvWkL4RFQHlg9kgpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnWxWrWpmaIuM++iiJQ1acjtK1fvzKbUpBjpwRJiLwM+GdYx/3
	JLRN6oP8OdtnkZFGcXNwfNYrJNbO+Jjkk66nRX3afO8KFzijuWzsy78WbTsoihSN7ReXvu3IEnB
	fnhl5PZ0s1KuaALSq+/yAJCZ6iOQwRdw=
X-Gm-Gg: AZFdTZc/blXG9//MOxcquyb1zZO73PdpAUCZp+pwakfe9frkgVAIbNmnBc7AZ8CI7IY
	Cn3QhvSyGVqU1SAKy8yIl1qfJjsOwupIue+0aQlUsrxjT+6ogEdPGR/3YBJwt42spDnzzHuoh6O
	vFcw9EnIEgxigCy18nL/juKkAPiww61bqgVy1qbFSM0Cfzhc3gPl+IboF/bV73xVB7ZKpCYvHPR
	MWJIlpyJ+KVlppIfPd1M7U/cuH6j+Qgghysg52f70FT9hOgYqzWMDWC6i+zafYSj+WBiFGsCd7H
	G6czusLKKU98PMF2BxT2/WOZuLryWtuPHLNaFGKepOZFeumYssQ3d94nkuJ3oBDXPAkLSO5lBW1
	wNxQYTCFmmIVKe48jLbLz3twz8qFP2BQyizK7TNASpf3On/DiWoEfPMQ6VkSs3NHqQ3PhK7E5Cv
	wrVyLiEUpXwqILUGUu8KBd3PyUvY8tm4JDnnm50kEWRBt2XZKEWALaQWCUW0xWZ1hGcQV4hFFIc
	gDgMVoHqM7QQbF92oC0A+qO422kR6d1+iC1u9cdHH6uaFAOtNy2dHn8n+2ZlXleuKt45BajjpFx
	tntLGf38wq47kVnb8hBSjpFi0x6bdS5uxywVahM=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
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

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
