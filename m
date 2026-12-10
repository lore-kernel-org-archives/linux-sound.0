Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923315;
	b=RcbcsMgVkjAwZ/R6iqO2oh3lRmx/7gPrGi+otA9c6OwdIYxYkaaFM945niIzhNaKDM2U
	 i+wmvmMqsDXg7SWY0YT08KHB/PVxIdikpZowo73b9S1jvE4N1io7lOpeCJ9YZ1hehhxAE
	 RSe+nUb12ba7gKfizlU7cfODsYDIvHk0ygxIdZUioqE1bWkPz964fX18EkaRIq9RTqwxH
	 xd1y6SB8TeAOD7pyhlZa1am+Yf/aElBfIdPViApvn98pZEkRYmiYzeH2fDleiTRDkjS1I
	 /QPoea0rHTksIhSXhXtb6RB7vX9xpvUMG2vs+MedG+DeFM+Jrd8NoAezFiqWifbBYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
	b=K7tXne8l/AAG1pMiK+F4dMtHtJFt+8PzBnEIKV3wlvk01kE40l4NcrvIxOJU6H6TNtL3
	 T5c/zP2nvQO77+/CpHB6TuGpr2XaR9N0s8bxpxVNf6fgWYE1Z1WgMtexU8Mz5SQDTQvwQ
	 Z19qI9GVqh7zd7rwQrtFq4Y5tGzzywnDJyw6UMEgJ5nMneWwk8fS5siGDIwSmh7mK6S25
	 S8YZNueVdodwDr7x9pH+pB9TfDOOW3ApWe0A0+eU/4UiF4Qq4vkaatBpBZTOKQ2ssCTpH
	 TA7qhRkkpqIVzQOYuzwcqmGTj1qwh7a6i+2AkBox1c4zIS3tKmCAilSp9uYdOrdBRSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5A8606A325
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so4010388eec.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 09:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923314; x=1797528114; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=JHgmCAYLQZJV7/kxND3pdjeDNfK4+tcm95jcz0xjEn3MJaxOAEEpa1QNvAnp0ckN1Y
         XwGId1ry61VnBn0Esa/vTzRfMxGoyOIJvcCRkRsz3O+D3tfT6FdqK7FMe+4SHmOStMn7
         bgjcm4Pd/kR7hmGeMgruE4IVKAQ835RDgwt5ZP4FkKcreshcwUx4wIZhboS2h+HZ3YKK
         FtXzUapy0Wk7tNpX3ujLpEluBiGR4qur7a4zYolVDqn+81tdFKRB6FvGiHE2XlAKSEoU
         l0EfL5U4djqoJXXD533vgMRyTrjV6+th8daeTpLLzi9WSG/tfUZ/wt/zhvR00ykQJWpc
         H0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923314; x=1797528114;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=BWBfQdLnlcqcaPSj7iZ/2EH+aLJrHvxyZqviCuYpHJqyGazHMJHQr7fK2XRmsxzAMq
         HIT34YBL5YBxnmeTKFwBYMXZnLDdbMDHuTVOxOunufUAePg37lzc8aS3m5LEFTJ4st6M
         ip7hPmavWInHSGfXqNVB2DxqC8kOsZsiExYFSeS8nWTiNXWX/UKWuOtmTwA4LIirTdQm
         e26Dq581HIy6MHo5t453UC9Z77JaxMrJUUynOkoiDay/J6VPqYe7maNYvOpPXXfuQ7qT
         iqOgTA5q3sR4uMrEtSUBpoC3siEa8wZ3NlX4uPisAllNNitrk078LfJNmzcWLQndCRZ7
         gCfQ==
X-Forwarded-Encrypted: i=1; AL+hErHNOig4iM1L/1zIL0xmqPtySz57uszleG2wvoxMKmqjtIgRnB/+I0g/s+ZFLIHO4CGq54l8XXsPY4iZtg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9pUX5t+asfYQWQ82J5V1mcV3dbs49EkyeA9vyKwzETS3LaJ/Pm
	iat7RlNnTIaYX4Nh0durQoH5eKV/2oIuYyjLZdfLBPI4zicr95p1N50U
X-Gm-Gg: AZFdTZcTz7sYvrOcNOHyqs289rED5u5JFKwM0hB6tRIi5C1ZZavEwGB6aAWupfmnd0u
	x8d5vf05cP3ettdPYWGlN/gIRvZ8JPBSf7s8yUV/eeHA/Uh1KIECPiyT71Vhzz3lSZLSQyieRW9
	8MqWMiSwvzyhlwuFQLYzMxvlKxb7RHfhGWfZsOwCmm9cDTSqg4ZSkkc5pU1VuDuBvYVgycjRWU7
	zKSxh1ILsh1yu0kV8z4OU2g6Z/uZ3Q9qTl+k5xAG3as6NqvpzJnkJZM2yeejMhsO1FUqPInF8fO
	N2kO8cz3bvtB9vX+7qQIpSQGaGisPwn1+Rgbi1cpF+u4eGqYn+8/TGZoZHVzeGnSWaDasKqEJkx
	8+UzQHaQCOZX/gf5LLWXLA6jzCn9NxBeSF8LWpTbJdOzm7PBPGvu5ILuDQSD/kFxUZMJT3PXTIu
	ZykYIiMZRA7hq59vZPbJrUJ6Q8UGwYYv2JIqbj5PXEn1Ybrl3ehT8V6WcSjuKU08XVdW/mZxOk9
	gceeU2mhTlZGCjtwmivfNpzEqE4jAVVPMPUZrhPF3vbdVaDD1YHid2dSmOTO+/3GN2NORBYREG2
	46Rf80NsriGXPd06dE+qTa/fW3U7O/0/mM6M0afpg1A78WnUTtdSZT8xIWtMmrjQSQMXiwfZ
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr9411548eec.7.1796923314331;
        Thu, 10 Dec 2026 09:21:54 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:305c:93fb:9fea:a2cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm20989003eec.1.2026.12.10.09.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:21:51 -0800 (PST)
Date: Thu, 10 Dec 2026 09:21:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Laxman Dewangan <ldewangan@nvidia.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, 
	Heiko Stuebner <heiko@sntech.de>, Herve Codina <herve.codina@bootlin.com>, 
	Christophe Leroy <chleroy@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Nikita Shubin <nikita.shubin@maquefel.me>, 
	Bartosz Golaszewski <brgl@kernel.org>, Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Message-ID: <axrfZ_L2D4grDnEI@google.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>

Hi Linus,

On Thu, Dec 10, 2026 at 03:23:42PM +0100, Linus Walleij wrote:
> Hi Dmitry,
> 
> thanks for your patches, much appreciated!
> 
> On Sat, Dec 5, 2026 at 7:39 AM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> 
> > Dmitry Torokhov (12):
> >       pinctrl: devicetree: Factor out dt_find_controller() helper
> >       pinctrl: devicetree: Do not re-claim hogs for sibling devices
> >       pinctrl: Add optional fwnode to struct pinctrl_desc
> 
> Applied these.
> 
> After this point the patches do not apply to my "devel" branch,
> and needs a non-trivial rebase (maybe other patches fixed
> similar issues?)

Is your "devel" not published to linux-next? I just rebased the stack on
top of the latest and it applied cleanly...

Thanks.

-- 
Dmitry
