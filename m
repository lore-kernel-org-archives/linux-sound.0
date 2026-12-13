Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184206;
	b=fw5k8OD7tNRcqhNb26jVvgMGXHBU7qDahaNJhl9WI6JmekdHw0sDdrxbGYXNXFx+yaoC
	 xS9W0dHUNwWuk3/f1+DgYnaXj6A3drxIyFLafxwlQ+dxu7RJxSeVE3ZMiPvsj/19sQN00
	 jnv6iN9d2MHkqeZWmR2yps9rFNT9ExjwlpC65kxE2XH4vtaUG242FJebp7KgL50fcPEWS
	 tjs5osdQQy5ZOoqsUdSACH19FnOLcTu1izkJjmdsTW/hw0Tmq6cBS7BSQebbmbct4hajo
	 TsBcyP8RlfJFBJKc+YK/H6Oo0qhmnDr2AcR2kmu005haXdseUPlyx+NPHf5f/HyN1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184206;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	b=vJkGbuDJRbvC9geGJ1D1VGONe7dL8onGdjygux8OOVXW9jCV/PXhWZYXQqnySsvS0hTO
	 CsoUrMidlwr2d8KwO63TkghCt0Uv+U2Z+4IpoRyffG+rJ/1Lg6aWFGTQumNfdOGT9KpJz
	 S1NQ7a1xzdg3415OO2LD3sEESjC+m1d4Kql42c1ud2628vPNpSL3sXOt5IsQoSqhJ7qda
	 TCDYf+EmPwNiH/uhmFtZd8Jfe6KzAKpe1FvsM3t29feva0AEEyDi2h02qxKEv+NDCcTG1
	 co14HxIkkPqv0y6XuQbmd3QElpYVQMuNDb7YZbokqiqwm414c4gpo0sG4LStaGZtp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/dvgZhp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37084606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/dvgZhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFD71F01563
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 17:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184205;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W/dvgZhp5Awpvqb9QdXQRdYoaPBT2ep4t/b3OoKQig9079RjQxAS/QUT8BAr5/TNZ
	 kvAWgurkhpbZbg+RhcVxWDIyjv1GOjZvJD9/iGVbfms2Q8Vxoa26xqlBCFrei3oRLh
	 JjPNdYsK2XfcJOhV1RjaQvpUuXMlCUsnYYiFx9V8ciTdGBCmNrDys2cXnf2pehCeP/
	 CGchZ4WMpWBgO3efpJ2A/sNv7Yy5lpNya/KpgUIDe+HuBkxCrH9aR+mYb8VfEujTHQ
	 fojxUO2o+silXETJSZV972YIaLtJpLp1F1zndCTag1QZOn0/54jppEkUpgAVXAFoYI
	 OVe1zs0YmBFIA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1666865e87.2
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 09:50:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqo5oPDTGCEOcaZGrd5lAQ3JGkk7yPum+899/HzoCLVIMgAC/zn6gE+zpjE6oxX2/aqnG+gzT+NEB6Xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4B74WrWkcXfFUn8s4Yp1+puqhRvDJ1IfDoZcxdsKm0+aZAwSt
	aa8GQ1Aq86L0VDL688sFvdZlP0uW9Jo0t1yIdxdMrz660ngJ5m7Fy6Gv0ndnJ8pRvgCkghguhwh
	3GIXn4PppoXJFBxou5VlvDxtOZ5A9VRA=
X-Received: by 2002:a05:6512:3988:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c51897d2a9mr803417e87.57.1797184204701; Sun, 13 Dec 2026
 09:50:04 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 18:49:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
X-Gm-Features: Aa3M54pBdl9smWHiW3OlXOWjpjz4J6j3sfxL48ZyrOAjWYafW2owQfghjacFUYU
Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew@lunn.ch>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
	Simon Horman <horms@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?UTF-8?Q?C=C3=A1ssio_Gabriel?= <cassiogabrielcontato@gmail.com>, 
	Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, 
	linux-doc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:03=E2=80=AFAM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

I have one of those USB adapters that I used with a Wingman Extreme
joystick for MAME.

It *still* requires very tiresome calibration every time I use it...

So the above seems to give the impression that a USB adapter
solves some problems related to "analog" joysticks, they don't
really, the only problem they solve is to make it a HID USB
device class problem.

But that is indeed nicer than trying to use a gameport.

Yours,
Linus Walleij
