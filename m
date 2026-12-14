Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263636;
	b=y8lgmEX/mZsuaNXyX8ccwThrQpz+047I7BfAi8LN9eWnLJwr1qnCd+tnWOAQCyubonsE
	 WaTkNlZSAJC+dAtuFArY703JN7lLyjZ4qYwGQQpVexb8uBtu0FZMJp+VhXk6VDqAFk+e3
	 7X0aBREEsFcyckFKF41j4lZvuQxLwBSSsqUeSIdtg7EEP/K2uvZf1NwwqmvOszmzv5891
	 x57Emp58vQSSCBlPEboFkd+rLCGbIlQvQ8ZN/i5d37vc08+Vy89TUslRE1mwQcPtajx7u
	 Mm//WKp1l/IEr23hjzHobhaUYv1Lx/YgMmuvxCYE/AB+dbjxq1qI5XfsnHV3hASxiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263636;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iJSlXv1VFSsvTInxEk/Z0EoKdHUQNaMwepSOYPRR2II=;
	b=q8zYk3QRVjMWiOTssM3C4IlIRbEHBb7vwO5Zzn4RgCEvJMlNHfTRo352CdaEhDRvR9qW
	 2vHPSKhzNub0FHM9t3jgoU0urw75cnmlWbf448cVDJglBntpI8HC32GMpGf7qb+eECghu
	 5pQ2MunUwcFDJ3fapFzOuDH9HdKXXgUGOOgpjYKe7pGH+roChxTYyMCT7ctE+jElW5X8h
	 Sh/yhQjtsTtIDJZFYWakklU+VQYFINYfJCHQtJyWVa6vCfIfTWk0ujy9J2tn0LU9LmLHL
	 a+uSNkIBaciChAe6a+yhEtyfVrZBjK7YyGvd0hdD+TjHw1QYE4ND4YQ7M+T54qACKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkmHTZnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A8B606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 15:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkmHTZnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D349C1F00936;
	Mon, 14 Dec 2026 15:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263636;
	bh=iJSlXv1VFSsvTInxEk/Z0EoKdHUQNaMwepSOYPRR2II=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CkmHTZnIcYYINMsLttGBd9ykiIXIc29cJ0ilELJVOZb/IZiOeIIF8fo2Dg6Ef21LX
	 gOhmQWdtYG4LpQWyjoG8ji415Cawt1VgLyejK/kcTmFK8nWvClazIwy9zI7+EtUjCw
	 +kj8zsg9qwcljaD9bqlTqJjO9OZMajuoRh2O5DHV9QcJNT/j3NjSMZY0RJwRV+fQvA
	 9xYeSzrDIcKTdlQOv3NQCxTUfdAYYfZGrM4TyOqqKdITLmC2XHUTP84t+6gm7Udwgh
	 tiqQ9oT9sClWAFyA1YBKCxXNG07ldOy/7MHQTKklGg2EQoc/HLsYEjTnf/GTqVGlKW
	 Wlld4VEkKUJbw==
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
Subject: Re: [PATCH v4] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
From: Mark Brown <broonie@kernel.org>
To: Syh-Xiong <1850029304@qq.com>
Cc: lgirdwood@gmail.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com, 
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
 Vijendar.Mukunda@amd.com, broonie@kernel.org, perex@perex.cz, 
 tiwai@suse.com, sound-open-firmware@alsa-project.org, 
 linux-sound@vger.kernel.org
In-Reply-To: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
References: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
Date: Mon, 14 Dec 2026 15:53:51 +0000
Message-Id: <179726363141.34690.10617078548317620166.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=804; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qJjvZG56GVH1a/D8SJ2lDod1a6oAEuduqUbXO1XqxVM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVBAVs4uZ8PpGs/Ol/34QIEdva91uVQzfKl2o75a0u6
 FU6fvJJRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZS68fw323hdN4nbtdtF2c1
 /PLb2JWwds17s/2XD+VdFS5ZaV2YbMPIsP/ppuj/ytb/GyIieOIN3Pl3VAvMead0J+86o+n93/l
 TWQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The function validates the ABI header from one userspace read and then
> copies the payload from the same user pointer, so concurrent modification
> of the user buffer can make the copied data->size differ from the
> validated value. The unchecked size is later used as a length when sending
> the payload to the DSP, causing an out-of-bounds read of kernel memory.

> +	new_data = vmemdup_user(tlvd->tlv, header.length);
> +	if (IS_ERR(new_data))
> +		return PTR_ERR(new_data);
>  
> -	if (abi_hdr.magic != SOF_IPC4_ABI_MAGIC) {
> -		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
> -				    abi_hdr.magic);
> -		return -EINVAL;
> +	if (copy_from_user(new_data, tlvd->tlv, header.length)) {

Why do we need to copy the data twice?

-- 
Mark Brown <broonie@kernel.org>
