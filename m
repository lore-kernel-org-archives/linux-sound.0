Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125325;
	b=p9Kmedl/a/G7J6hye8Q7qrNDIAvO9AwNQMOUnz+BFlKen2ke+mx0mJ59dkBjXnaBS8py
	 XuTh3gm6lFfcg000idrgRzVjjPnR789XiOfJBTk25hRD9Oz5mFcwDvNT3HC9wW/41MLyF
	 F2QjCsuVeRSRQuirMFT83zl0iAVQgxvKMt/KjVr4fhLzJtGCwlbSnRbgQRDvXYVUUp+zp
	 Kk3+DG0WsR95PduIQa1lj8mmd6sDj27Gs/lCDo5nmpPXYWGYgumQkfRLehNWfVHB3rNJE
	 bJg1c2l5iMgAomKKSvLq1AussBYSVKXfxQka1rJ8BNheM5voYb8YuTwcRhc09miSL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125325;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5XfyQFuRNGrGrqXCZteS0lxKOrApg4/qeqzW4n64068=;
	b=yH2TkPgS81chxrDTPp0I2IRCJB9zJh19Smp0HBWZxJp73Czfl2Hej1FL3WeZnyOqjXFV
	 HZ+sQzjzw7HLWGBgPJt28ldlfxw3XuBEmgzUVZPwis+Sc6LmR/vANSx8AT9iJ/+RARsL4
	 L1LaQ69XY5V6rGuXXr1239Q9V9cUXJqitFI0sy9HZV3uUnT8hbdJIt3oYVk644jKOIL7o
	 RIDzC+zTxOnZyNdAlLlnJeWu+CTS6B2NrWAcbh/cjrqu6vK04U/s9DtshICLkNekn/BDW
	 IdRiWkoFed4hh6uwozh7+9L0YAa0DToUvU9SFr1GRZOxFwuxWeP72viaaUpjBTnjUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OZBH/cCu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C00606A33E;
	Thu, 24 Dec 2026 15:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZBH/cCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40EE1F000D9;
	Thu, 24 Dec 2026 15:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125325;
	bh=5XfyQFuRNGrGrqXCZteS0lxKOrApg4/qeqzW4n64068=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OZBH/cCuPHo08mCAMmwKsy13zak3ClrwSimgMcperR2XcDkY0bEJ2J3/VwC6tZEhk
	 kfio8BuWoK14MCbKaS841IZos8P3JDa+88Q4yO4LFgekx7+xiT3sXVIU5mUA4bQHmB
	 Bch8920qv98ZF51KPwWxbGDa9wg7QKm3IIaxZP3JcJ6rBt3iwMfmJape6trQra63ku
	 Qnmu0ahCCAMOJtnEmkKiKdsZHlXtG/Jvun4YrsazvKkXBMieIPf7e1+e/3CrgD79eq
	 Qh258k922bi1v5K088gxZnKh46Yseka6CALmMFJlzhxH5YOTycEz5/tVF7Vle3tZ6J
	 BHMAvJf65EY9Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 4668D3D69934;
	Thu, 24 Dec 2026 15:15:21 +0000 (GMT)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for
 ASUS UX3480KA
From: Mark Brown <broonie@kernel.org>
To: "G.Murdzheff" <g.murdzheff@terazid.com>
Cc: broonie@kernel.org, Vijendar.Mukunda@amd.com, 
 venkataprasad.potturu@amd.com, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224072049.82958-1-g.murdzheff@terazid.com>
References: <20261224072049.82958-1-g.murdzheff@terazid.com>
Date: Thu, 24 Dec 2026 15:15:16 +0000
Message-Id: <179812531694.962067.3393648227420896812.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=broonie@kernel.org;
 h=from:subject:message-id; bh=HGY7l0JRqd1/pEcw5CQgXXtgoVeRUJ4rkDTLmTFQNvE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1zdnqnbzEo3/eZHykZfPylIPtCwu/pmVvG2UNX0cx3
 ttZ1POyo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMR3MnIMEFnssPy5J2fi5L4
 thexuWwwaEtnL1M+cPVze5v2fMnzVxn+R2g1zS80tQnrdYyQ+n67ZgLH0uXHZ3z7rrvoe7DW0ad
 l7AA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The ASUS Zenbook 14 UX3480KA (Ryzen AI 7 345, ACP PCI revision 0x72,
> subsystem 1043:1ac4) has an RT721 codec for the jack and DMICs and two
> TAS2783 speaker amplifiers at unique IDs 0x8 and 0xB, all on SoundWire
> link 0.
> 
> The existing acp70_rt721_l1u0_tas2783x2_l1u8b entry describes the same
> devices on link 1, so nothing matches, no sound card is registered for
> the internal audio and userspace is left with a dummy output.
> 
> Add the equivalent entry for link 0.

This laptop was already supported by 914359942afee (ASoC: amd: acp: add
ACP70 SoundWire machine entry for ASUS UX3480KA).  If anything else is
needed please send an incremental change on top of my current code.

-- 
Mark Brown <broonie@kernel.org>
