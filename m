Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912640;
	b=4eoQCe8Y18ywWt+JbABLCb7JmS9hWczb323M+UbwkRbvOvEHKvntn7yIWy7q60Negav8
	 GM+3Dr6WZ+hZvqx+cF09qc8gLcKDS8+sjKCsXCpsWnhjHtmAuAWdCq6nyy1itGLVZiJ5i
	 znDGQ0wanGOj2OtFmepLnX95w8XIEWQq9B+rzz+IWbiqQa/f/aiMAuU4EREa8Zxd+FJSg
	 +q0lMBEPoa12zXXlCQltpEnjDt3I1srQDhDzG7c4pwDnoPtKnwYeCYey/UI0LuOCA5kQk
	 swe9o1XwZbW0JKAGFy1mC+mXsa6IftGyU88qeikPofwmuh7+7p2i6R02CQnsjidd3kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912640;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDZlAfyl9XFj9+GYzH+EhuZ6sfpsvuP5z7PXwBrlfwg=;
	b=CQyI0aPUsl7CJcHY1iKoXSG6ih4pdjtsvCMh8jkMi1IDy4lltokBAvb404/VdDCUkuSU
	 HTTb8jpKYweMSoivzcK7orBNuJB98aB8vTuSm/H3Oq6CoCuXh7JB+205kJNc1t8VBQ2Z+
	 9Ya+0A3rTmcy48QyvkND4ojbRIEzfTA8sa8uDgChasTfgh9v90ftpPm9nJemsFSTPB9IL
	 qIR/P3IHSKAxWi/5tWshgJeW4/bhVHbnBVPTpkMSAgKjXW2VFEMPHPM6vQaKpcTtHM3bv
	 bmb/ZMznw0k4/75iUBOBRbjTLBWQCPH4TBLhD+0BKaTM/3Zt89F5lrK5C81GzdU6W6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXRSnVnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30560606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXRSnVnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086F71F00A1B
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912640;
	bh=gDZlAfyl9XFj9+GYzH+EhuZ6sfpsvuP5z7PXwBrlfwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cXRSnVnObauqeAIKUO1CFhHUig9A+1+jjuWa7v5ut4oJmudIgmAv5Kvy0aOi5ssYz
	 c0Va7QNZuIVnoaAglLi1gSxaLmqzWNW4oFGNJ9RuFDDSq3YkGrzP5ewnuCEWM1uSbz
	 pXMLS/ZRsA1cfKnmiG8f0xkp9//o+ZUgT718C1N2Msv/I7fAfKtLvJuDNVO+pC0TWo
	 Ew/e0JGu7s3BgqHaCAly4ldscFx+1SojM1qJEtQlW6aXJBBZhDoKWlsgsIUHSJ+eeE
	 Tq1i97cImQTghTK1dd2V18MCsf1dGRPsSYlM9kL0CKyzujBTDOcn3PEKHPNh1zhoMo
	 v/djpkd192GHg==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so8910671fa.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:23:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfDGm+fJBFIqbYwXn/r2iqSNhbTGwsVf9R5C5Ex19Z/k5Wa/rw9WxnFKWxfWjkDxyluvIZE2Ak/q+I3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3LpZ9zgJH3bdZEdt9hCjh/+fB6VRDLWvRqOBO7Rg3YuxkzcwL
	Y1ox5cAD8nS0nwqQAHPQe3m1Wfa5oTFbpZDxRkwQryUQF3UTF8F4/84tbpYzh7vo5CBON1GnQnB
	/v7nuLAyQHbUtxCwh6tNJeh/+nbQXjNE=
X-Received: by 2002:a05:6512:3e0e:b0:5c3:a0db:76dc with SMTP id
 2adb3069b0e04-5c4218dd0d2mr709878e87.17.1796912638762; Thu, 10 Dec 2026
 06:23:58 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:23:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
X-Gm-Features: Aa3M54oTokLvUbnOuuEoLe6jmc3ELEAfTesVuiH3HLYqnvbc7m9RSx-SI6iRkaI
Message-ID: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: Fix firmware node reference count underflows
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
	Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	Herve Codina <herve.codina@bootlin.com>, Christophe Leroy <chleroy@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Nikita Shubin <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, 
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

thanks for your patches, much appreciated!

On Sat, Dec 5, 2026 at 7:39=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Dmitry Torokhov (12):
>       pinctrl: devicetree: Factor out dt_find_controller() helper
>       pinctrl: devicetree: Do not re-claim hogs for sibling devices
>       pinctrl: Add optional fwnode to struct pinctrl_desc

Applied these.

After this point the patches do not apply to my "devel" branch,
and needs a non-trivial rebase (maybe other patches fixed
similar issues?)

Yours,
Linus Walleij
