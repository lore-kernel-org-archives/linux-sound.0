Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818706;
	b=TQw+O8W9GHcRZuUk45I+KKBRm9zlqam78+uoAWonVgFDFOynqJNafzaATUE9WWbWyuvr
	 SiJOemId7TSEZ4dv9oF/rSQx17HcsPrkp2tcrNqAlEqK4BZWku/N7rKc9bSRQ7GzE6pDQ
	 dpRj3OEBSdY/RwU8K5mc3n7U4fw28/pZ5MGi0FFGZfP7cVEfVQgv8UyVErNuT9OTIEJLk
	 svyrlAgDdq159OyQ0+UqjNAwwOci4wA+iAooZdyPeUrtr0XxhLaG5A8sI/2TLzuP09nnh
	 XRCEUPdriSrkaJKcLogch5tx+GJIlPtdUnwrvgDDhyqh07oaPuwQ1YTeAU0771uEDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uJEb6DU+FwS5nQzYdVfX6VVriey86ZnYr3RrCMQRHSY=;
	b=LnI4qLUJHHRaVrI0BOE+pUUQcqNsOYLaGlXax1AH3pI67kkPKAk0o7Nv/fzMnAo3v0IZ
	 r7vKFmMMloJ957Zt/vn6r5W+Bq+PcP4qzXiPGALNM81X8o3DqsZUHGhWVjH3nDrNRXQZ4
	 V/Y7moan2aVNXTbB92o21Gf7ScG2+2IboGlUimkmdZtQlmc7FbrFqcyalMvQPygiQbW7h
	 hyBU5uKCFBxAlAFDoxh1z7kP0BES6QJC7yVb07dDlOdOOC5y+0WJFHPo7SDGPbSragf3x
	 NQKZF34jfRUiEWSpBFsBtzWI/+fVHO9KMwVg3lCy7aPyPS9SkOSYartHX4oNVZH711A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFF3WgEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77551606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFF3WgEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001DE1F0092B;
	Wed,  9 Dec 2026 12:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818706;
	bh=uJEb6DU+FwS5nQzYdVfX6VVriey86ZnYr3RrCMQRHSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFF3WgEZxzRT1l4fky2S3eTugT7bnGdVELUwZrn3zrvsgn5d6lbMyVfGWC6olIFl6
	 CRQH2Huu39zCo97OvUz4g4FZ/lCn09BgIogxevRZInV45CWr8kVh2mZLu1naQb/M/e
	 ZghKsIw6pkB53TO/G9ET70QXQ8drLxkyWEYggsHDTV897P/B0VtmiDzrsNikxS0D+8
	 PzcX638LgJcWd8D0nSumDJ+HFnWYorcSxdkplrAsbRQNqBoxEE+xrwmux4oQl/o/et
	 OVxxrF6FbkLcqaWfiz6SbPKh8pP19L8VeBaQJvnluD+XdMOoItx/TPPHpxtyShJlgv
	 iWF286otrKUHA==
Message-ID: <sashiko-outbox-258722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: tas2781: Fix wrong config count used in fw
 header parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209120843.810-1-shenghao-ding@ti.com>
References: <20261209120843.810-1-shenghao-ding@ti.com>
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
Date: Wed, 09 Dec 2026 12:18:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: tas2781: commit message misdescribes OOB write as OOB
  reads
--

commit 978b584af4eddeb25aa88d3b8912c154e3667dcc
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: tas2781: Fix wrong config count used in fw header parsing

This commit updates fw_parse_variable_header_kernel() to use
tas_fmw->nr_configurations instead of tas_fmw->nr_programs when populating
tas_fmw->configs[] and advancing the firmware buffer offset past unused
configs.

> fw_parse_variable_header_kernel() iterates over tas_fmw->configs[] but
> bounds the loop by tas_fmw->nr_programs. This causes out-of-bounds reads
> when nr_programs exceeds nr_configurations, and leaves cfg_size
> uninitialized when it is smaller. The offset adjustment for skipped
> configs makes the same error.

[Severity: Low]
Should this say out-of-bounds writes to tas_fmw->configs[] rather than
out-of-bounds reads?

Before the loop, fw_parse_variable_header_kernel() checks that
nr_programs <=3D TASDEVICE_MAXPROGRAM_NUM_KERNEL (smaller than max_confs)
and that offset + 4 * max_confs <=3D fmw->size, so reading from buf[offset]
is always in bounds.

When nr_programs exceeds nr_configurations, the loop instead writes
config->cfg_size past the end of tas_fmw->configs[].  Describing this heap
out-of-bounds write as out-of-bounds reads can mislead stable backport and
security triage.

Also, because tas_fmw->configs is allocated with kzalloc_objs(), the
remaining cfg_size entries are left zeroed rather than uninitialized when
nr_programs is smaller than nr_configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209120843.810-=
1-shenghao-ding@ti.com?part=3D1
