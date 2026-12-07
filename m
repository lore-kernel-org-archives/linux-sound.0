Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646196;
	b=J65APuZCHPn1++qnLwp9LVCKVcH+XpOCpe+0FK4KSFI8rySSkhIiQ93UY2nvKsJVlwcv
	 lFAXwbTPl+V31t7/mw4qH7oCgy9UUAFnpe1YujNG9XgT9ee+1bH2WgLO3zAOe2a717lBh
	 nN7JLoTlMvJkOMs+yZ8xgpgFQDdLowdFj8sD9TB0FzBJ0iY+jSeZtL9N2c7qRUPRgd6Nx
	 lX8KcVxSessJMfSJoKMySXg1qs9sOEoSfsHgGzn8pm3Nm9dCn0cjyQ1qtDO/1O4/nO+46
	 EAj5cX2lJIrroD3UVze85G9QMy7JyAmVHeu4wXAlaIMnVotglTl0nEyEc2bhxFxMQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W5cn2xPJft6oNvcHRAKZEN0Fl1Yx3LYSMI51fuscDRs=;
	b=42Z281RO/PYQaB4QkUgTPzbZhWTNhh/ZMbX9IR7FDYRzawwBqEFq76A+Qvk9jSpsQ2uE
	 cQ73/WyFisLdsiCxFw/l92Vf/lBFl1UcGNYIp42CIbYVyIBzePdXQfGGf1QtXdmMYFAKz
	 cZOF0piYwC4ASqMY6tvnhx6v/Z2K7HImwXvSh24iC7VcN20H6DV1w4m989E3jXe8hmnh1
	 +XoTVO6ysoLQ0UfomggdRkFDAQDexDsg749sESR5ng0TxiyWSNBNN5pBpqHXok11oyT31
	 TP7DI4uNgnulZTjbvu77bDOGkZsIYr8UW0hqUFyOyDmNGqVQD9wR+kUpGpYOoU9Y8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA7doPZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5849606A337
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA7doPZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7B61F00A07;
	Mon,  7 Dec 2026 12:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646196;
	bh=W5cn2xPJft6oNvcHRAKZEN0Fl1Yx3LYSMI51fuscDRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MA7doPZ1GTkWxqRAGsY7bvmFLxW9Kve0NQIOW9IIbKUe51hKFnYIK3ZCyWpymVWdZ
	 XOkisrU/vaKBVtizDHKBg1jkjNXTrZhwdQ4U0PTqaro0p7VeDscHO4qFaOl49yz5Qp
	 6zo2FjDDc482Qiua/NzHqg/0d+oo6ePIoi6zr4kq8I0U5m0VqJWOheq5Tl73kwPN4x
	 SkfperBaqfcMiHom2OVlsEu4WBsZObqYwjwDSzJV5rsnNpC7DX019jfknt9039biMG
	 cpsSt8PLjW6LO8B/yp7Xds1lpUAt7ccbQi7sBJnu0mldPZwONLG52ZylcSAAotv4td
	 BwlFvrE9WCK3g==
Message-ID: <sashiko-outbox-254010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] ASoC: fsl_micfil: Fix clock leak on probe error
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207114143.491580-3-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:23:15 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: fsl_micfil: Fixes tag cites wrong commit 17955aba7877
--

commit 0166163443a78671caed83c621d75e02caf26872
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: fsl_micfil: Fix clock leak on probe error path
>
> With CONFIG_PM=3Dn, the clocks enabled by the manual call to
> fsl_micfil_runtime_resume() must be disabled by calling
> fsl_micfil_runtime_suspend() manually if probe fails.
>
> However, if registering the PCM or the component fails, the error
> path jumps to the wrong label (err_pm_disable) and skip this step.
>
> Jump to err_pm_get_sync instead.
>
> Fixes: 17955aba7877 ("ASoC: fsl_micfil: Fix error handler with pm_runtime=
_enable")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  Commit 17955aba7877 ("ASoC:
fsl_micfil: Fix error handler with pm_runtime_enable") did not call
fsl_micfil_runtime_resume() in probe or define err_pm_get_sync, so
backporting to a tree without the later commit would fail to compile.

The manual fsl_micfil_runtime_resume() call and err_pm_get_sync label were
introduced by commit 367365051b06 ("ASoC: fsl_micfil: Add
fsl_micfil_use_verid function").  Should this instead be:

  Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114143.4915=
80-1-phucduc.bui@gmail.com?part=3D2
