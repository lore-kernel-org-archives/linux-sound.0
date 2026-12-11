Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998338;
	b=y3tA/sr8AVkjV50wF7OOXHKKdExl9y+Gfgr6omqXzu5Xk61GC9pPZ26DYOK4yxO+zq6r
	 mf41o/tedDJPZdYonNuGu6fhHXYAZq0gZ0GHlaDwByaHPpMDRrrml/5mup/KK883CDcbN
	 QNWQfV5qp0JtqqGPNZ1sDEokRvi6LW0avzpXbjfbdiOljuHt9oyuQ3cWnJUs2InAccCWZ
	 2yVIM5PQCbikU6qlPPCCDoczlwWwqY6fh0b95jmV0VpVtwd+c2ij0vNGVPEWHtV/yIVim
	 GeIEKjuK83w5pOYgg5v9mp0QPDK3szvISlf+cqZFktmrlh1ogKdjEh6WOdSYLBnMWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998338;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+K/HWfMGT92GA3T5HtKXzksDK72QyrcDFNxT5DD6xkE=;
	b=F6M79+l+clh3EFVIRwwLoC7hOaWe0lxc8WYSCVbcaKDAQjTd/Qu4f0d5RQ7wOgomyUhV
	 duLufJIG1TyHddu1EOjF7iwVkIgtU47tqkHEHps4gUIJ6gDd2ilEkvlNHGbR0/ep1OISG
	 7k1bK/H6gQ4QyYWwqjxx+aMMpEGVQbrEzH4ctSiJPOtmNMRWckvPeDVghMcTmrt9cazZz
	 uZw9ulfcPLuVqiYc4JHGoCRyugoYDko+A+ElxsHKx/s90nkJ4g+guQlNdiaoliPyDhM+6
	 GujdSN+7BPaED1oJpXm6yFiQ8O+FfHMTOpBlpxbBr1gceZ4UNzvX8MByWFJFkapXh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gq/mIXvH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD3D606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 14:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq/mIXvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EDF21F00A22
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 14:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998338;
	bh=+K/HWfMGT92GA3T5HtKXzksDK72QyrcDFNxT5DD6xkE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gq/mIXvHGjmGawKxAwBgTJUhVPfniEsluk88RMht7UMNQMoylwU8ENS4puz3ua68c
	 DzbVGEnEu40XY961woiNiEA9BmbkEDY/88GkLuUAanlQUJeiZ34PoY1Dyy/YE70oVo
	 yzRauq5y5TQwT1HieQt3QPjuHHzWHPGumaClN8lkUW43rkTwZjUZd8OetgkdMGFiKe
	 P2F3cIL45awMsY1SUYVkflmePXsfUkvuWBZf6n2QzDrFzLvi8LuYsv7/frxHv+c3fQ
	 +CZZNsSCmXUegU2W2RjK+uvFwgpsg3Ynlvgl89nn1wqABRBUWDJ5Jv4UHOhvPMUQIN
	 fiJTPCmkYwitQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso686962e87.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 06:12:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEX+jTPDwDZqn6gGXVmQK9sSNmUlDI4jUZeL+lagZbSAB8MFBMkLhonz+BfoDJ8yhb0GWedXpWsibv87A==@vger.kernel.org
X-Gm-Message-State: AB4q+uETNWeW4fsBj37o1hxXcg/sy3N21oYOmjIv6ReHs5Llf7bnTfkP
	teBohZeynWl5RkQZfGQZIrFa+qmi4PyjvCTAQ3JywUJtLltg9yLceeO0fBteRzUBC3+2KS2Sr4j
	fB5dd6P5Khf9SmDobOtG7aTLupaKzR2Y=
X-Received: by 2002:a05:6512:10c4:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c50558ef1bmr626496e87.66.1796998336990; Fri, 11 Dec 2026
 06:12:16 -0800 (PST)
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
 <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com> <axrfZ_L2D4grDnEI@google.com>
In-Reply-To: <axrfZ_L2D4grDnEI@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:12:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLnpiMNp+ti=PQrB=m_xyDMB_T+BuNqB3D20ifokum0KeA@mail.gmail.com>
X-Gm-Features: Aa3M54qGVR09WGOhEBwYO1Dmzh_eURI0uqgHv69bi9V606rfHO23g8nidD66Dlk
Message-ID: <CAD++jLnpiMNp+ti=PQrB=m_xyDMB_T+BuNqB3D20ifokum0KeA@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 6:21=E2=80=AFPM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
> On Thu, Dec 10, 2026 at 03:23:42PM +0100, Linus Walleij wrote:

> > Hi Dmitry,
> >
> > thanks for your patches, much appreciated!
> >
> > On Sat, Dec 5, 2026 at 7:39=E2=80=AFAM Dmitry Torokhov
> > <dmitry.torokhov@gmail.com> wrote:
> >
> > > Dmitry Torokhov (12):
> > >       pinctrl: devicetree: Factor out dt_find_controller() helper
> > >       pinctrl: devicetree: Do not re-claim hogs for sibling devices
> > >       pinctrl: Add optional fwnode to struct pinctrl_desc
> >
> > Applied these.
> >
> > After this point the patches do not apply to my "devel" branch,
> > and needs a non-trivial rebase (maybe other patches fixed
> > similar issues?)
>
> Is your "devel" not published to linux-next? I just rebased the stack on
> top of the latest and it applied cleanly...

It usually is, but sometimes there is a window where I wait for things
to be test-built and not yet in -next and then there is the case
with v7.4-rc fixes that also gets merged into -next.

Yours,
Linus Walleij
