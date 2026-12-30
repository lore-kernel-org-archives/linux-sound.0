Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625051;
	b=hnD+YrHcmjonNCodDfrZ4PAVC3EJTD0TTijMbwCB02O79uypNrjjNGFrlNRl7+dQKPXP
	 y+z5qE2S1nCViBu4XRdK/FWLtVeT88tO8g4fXhhYFg5ud7eXnVwz0FDP/kbfnDJ2gMlta
	 wc8Z/uKYjqvbDA7eoMpi5MlTyA1GULH1BEZCdNK+uPThU0Hwm/sHbOwBF7Tj3qS0W/NEA
	 RlkNYUK+rnVfQtN2g1L9T+v/44MAilHBGXsnEpYkQZgaAZw9GATPLWVLpkTc1KO/F6zwn
	 PmcNmt/LTssOhmPS6QWI3CHBmbKNxoFvd55BxL2xLDt1LRO4d6RfcbC6/LLgX7Ck93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P+unQc3akCBI2pzixSN4uwGlifHOpvl71MKeTTYGANw=;
	b=x41hsuaKY4t72CoDDhRlqUG+0RzNn40khPkxN+honmmPcD3x3c18cAGaGUt9gg91J5Yz
	 PI9AYTH7roPZjGk3Xk1d/eOh0zZweMnwJN21f0jve/8u6JIwZb6hPy7gJR2+OYWACfhMC
	 Tr032OAHyMvz0haVU4NbjOi8kWeRdgB4flKGNiWD6MVB8L4SzU//iw2CihPYMGvhuezsK
	 Hnf/uZXLVXPcW/+1uFUh+pHSuPEgm1bzrJpvdzGjz2HWTmOZeWLWipA8u+wQDOdzxRx8i
	 +TGvXQCE7IkGQo1GE0jxsrocDKfOiTsNvReaNrkhNcRTFHQeiyBXPAJ1LNbqF6vrqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwrrnipK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E444606A31F;
	Wed, 30 Dec 2026 10:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwrrnipK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E571F000DA;
	Wed, 30 Dec 2026 10:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625050;
	bh=P+unQc3akCBI2pzixSN4uwGlifHOpvl71MKeTTYGANw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OwrrnipK8UI/aTT3Z+PwWMJb1Ib8FV5I2tRP35ihgOEAjq0ZqqE17yO+OHCn0tSUR
	 FG/yyMPm1xUzyU2WguMFAiRpw7X15O1g0yzb3ZvK+Bg9g0T235p+qZ8X2QcYFvS+bO
	 7ap4Ebvt0ehxpl7hJdpr4+XZf5nzXMcm+UwPCZdkHOSZyQrdYut/lmInO1VP5Efq3z
	 owpa4FtlgqM54ZbEn6Fj+dGg1eSP9s1EotK9weXOOexh7XCjLc+h3PGbNWdSuuIiAx
	 S088aIFZF7Nz8NPK5jjiJ0QHe0RkuDg82Ml8TG7pMTZMyCfVbBZdRSzfTNVw86A3j2
	 9wWtwH1Ntdduw==
Message-ID: <sashiko-outbox-292665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency
 from Sige5
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230095312.164558-2-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-2-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:04:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: removing fixed MCLK before es8328 fix
  breaks PCM rates
--

commit 56c283c6c1a373b5bf29dc3b25cf131e69e85b22
Author: bui duc phuc <phucduc.bui@gmail.com>

arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5

This commit removes the fixed 12.288 MHz system-clock-frequency property
from the ES8388 codec node in the ArmSoM Sige5 device tree so MCLK can be
configured dynamically for the requested sample rate.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/=
arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
> index c5b2f22402f5d..4308e6e712b67 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
> @@ -82,7 +82,6 @@ simple-audio-card,cpu {
> =20
>  		simple-audio-card,codec {
>  			sound-dai =3D <&es8388>;
> -			system-clock-frequency =3D <12288000>;
>  		};
>  	};

[Severity: Medium]
Does removing system-clock-frequency here break PCM sample rates such as
16 kHz before es8328_set_sysclk() is updated?

Without system-clock-frequency, simple_util_startup() no longer constrains
the card to 48 kHz, and es8328_startup() adds no constraint in consumer
mode.  When userspace requests 16 kHz, simple_util_hw_params() passes
4096000 Hz (rate * 256) to es8328_set_sysclk(), which returns -EINVAL.

Instead of letting ALSA resample to 48 kHz, hw_params now fails for 8,
11.025, 16, 22.05, 32, and 192 kHz.

Commit "ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode" later
in this series fixes es8328_set_sysclk(), so ordering it before this DTS
patch would preserve bisectability and avoid merging or backporting this
change without the codec fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095312.1645=
58-1-phucduc.bui@gmail.com?part=3D1
