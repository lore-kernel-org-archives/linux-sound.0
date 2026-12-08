Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714149;
	b=ILnrUlFhn8D3+ZRw2povkwxKxJGXHkDzkYccM5veDv514+S2FCTj06Dz8NElaKDEbJZj
	 R49I/mN96CNxcIX1Rca1JTFIO2VCioFi0sXMUf8lmFKLdW83lnlTvjk77Icv1bywSDzEL
	 H0iRoHEe6nW9YnNBMrkSb8G6Ub45Df23HNJfl4+zvO8CNOXgsqM49abHih9U2Mv/Af43N
	 J8udhAruS0jifEAa2b65lcoyFcI4VJHs8FYWKMIOiYdqcw/YFlQaS34Ub6EjlaEtxcMjt
	 a9E7vN/8YChxB6GUJvCBe1TC8AdH5SHLvcxVP6q4zAD6Qg1Q9pDoGMbW/091SS9vUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714149;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Rg0nhHNU1jtUAWQPYbQvAtwaH0Y/yAJbKRyU20qXJyI=;
	b=qoJq9XGeYMAjjhRsxLW/YRss3LJ8y0Wn6fCHpg0wmbkJQrZt8GddEpZLOL1vSiXE/pZE
	 IEmvKguJ/P7iB649d4jw5qDC2pmTA9EsQbT9YvRnO6hVuoRpEMEstR7p8PtLhYyOBZyos
	 8VhfDyk6uzT0wJ4Is08pFc0QPRkiff2lmjo6Y+eSqNvBO4xnz8GiWUGq9gic9M2NPMeFB
	 orh2u5Tpvst4H5VIjHNIMOxBThNQFywsQZrJRICOSHZXFfqm98xvAJCcrNjLENyI2EWiy
	 IeNN7fy9wS3JRaJ4yHIizpwY6yI41kWK6KBJT2FDvUMEEpFF03+lMStVXhYWBWKMo8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="D/GPXb4B";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D97606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 07:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D/GPXb4B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3B6E2C08C93;
	Tue,  8 Dec 2026 07:15:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EC9660259;
	Tue,  8 Dec 2026 07:15:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AC7FD11EA090A;
	Tue, 08 Dec 2026 08:15:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796714138; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Rg0nhHNU1jtUAWQPYbQvAtwaH0Y/yAJbKRyU20qXJyI=;
	b=D/GPXb4B+ieCQqyKSzlJ8K8Za54hQ4Djp2l4UU/A2OhwRO1sJKYwD2wdaieBf7UeRvqUxE
	zEnq+CJ8Y1HIFbtJYIiOmYCcViE8glpmfSazYxc23I/NAbGhd3s+YaHQMlaIKnbvyiKiMk
	t2N3pgRfVYIHSDv2/5Hs9c+5IxcmPPPWAbxhL9uNWv9WEG+vfAH9w4xkKEQVbb8gAydOjo
	NygauUVa5BHno86UnS4vKcJJ6x+dCoX7w4H7aRBiARLG7rleFwIJ5o5jafUS7xpKlpuz9c
	y+uXmwidC/WWoWv3rlwLD3fFybbHBaAHee13gfS1lMUa5Hd6pcCm/D+an5yGcw==
Date: Tue, 8 Dec 2026 08:15:27 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, Linus Walleij
 <linusw@kernel.org>, Charles Keepax <ckeepax@opensource.cirrus.com>, Andy
 Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan
 <ldewangan@nvidia.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, Lee
 Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner
 <heiko@sntech.de>, Christophe Leroy <chleroy@kernel.org>, David Rhodes
 <david.rhodes@cirrus.com>, Mathieu Dubois-Briand
 <mathieu.dubois-briand@bootlin.com>, Nikita Shubin
 <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, Haotian
 Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org,
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/12] pinctrl: pef2256: Fix firmware node reference
 count underflow
Message-ID: <20261208081527.17e65e30@bootlin.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
	<20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Dmitry,

On Fri, 04 Dec 2026 22:38:37 -0800
Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:

> pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
> to the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() calls
> device_remove_software_node() and fwnode_handle_put(), underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Drop device_set_node() and pass the parent device's firmware node
> directly via pinctrl_desc.fwnode instead of mutating the registered
> platform device during probe.
> 
> Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
> index 70101e3757db..53e64b85dfaf 100644

Reviewed-by: Herve Codina <herve.codina@bootlin.com>

Best regards,
Hervé
