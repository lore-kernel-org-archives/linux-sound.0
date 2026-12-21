Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817138;
	b=bPjQzl8YK+3yksqvwTm8T7dlUXOl/vUxMzXsX6zAS9E5uFhWrGuNIm8CYsBv8TDoGVjW
	 OlqKlSM07e3go7IhfelQHJeLW7TPK8Rmhb7Omo7Fg9j1YVg+gGDob/cRejZMRpptSG2q1
	 zKEFkqN2Nss3b6QciNk4Bsqm/BEq3jHOqLI4D83H/0ewoH4emg/wmREsCLbLjce0YtJak
	 s24pxNdO/hjEgcvFFqofxvnSovoKf8GY/sJrpcoksiL4jiZfs9XBkYB3noTddYNfFYiRd
	 jQWq9+3J2RwBHbwq57QuXyYtysqNtqSYwS0OawRi+xiStPJpLonxq9KyGR+DEryYTOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OAMfv2QAixu6xxTKK4IhdgaBf3nXNT4DoTZxdtzAatI=;
	b=CCLTr9LvyMwNcw0nafiwaM7U7zUmdOSbXZBcYRtP9BQ4vqo6GdptUX4Phq8TL54Utlt+
	 aqhfA7xBR8JlMmAjg/7YibfxI+7MpxaxpSas8E8KHydpoE6Gcngsw1IQhZwd1d0KbT4HV
	 roFN5OYq/V0MT8mTQBijQ9iy0meyISivmXRlAmEHcPvOHcpgickXSBKUniAmWjiHn3bpf
	 CcnZPCZLmctaVnufNMaBIntnFPch0FVFIwBTudi27HXhoK9MJs5KUcaYq5s9PI5tPkzoO
	 GZVsVd8MMDkia5aScmd2QjKLkuFS9Ufm0+pU54VB168pYzxxX3eUdVNOCJ9a6oYgmlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmhWStHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B39606A334
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmhWStHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FE31F000DA;
	Mon, 21 Dec 2026 01:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817138;
	bh=OAMfv2QAixu6xxTKK4IhdgaBf3nXNT4DoTZxdtzAatI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AmhWStHm1m7VoxgwU8rC4wKIV7Dywp4vXRdi0BZ5Bcw89nmDadqINu2NGEU3fpMpO
	 7XM8wOvooQURZ6049WuAw8HlUnLnX+7vqnPmKW91CeTNMje0+0bSFsBs6Q8wyAAenq
	 BLpPD/Il3q3SWibifTPevw25SKJoLO7T+wgNM+31Xxf13yhkbSySh/Jk3OzEyzyPV/
	 3owWbSQIhRBL8GLxGZHPmZqCpq5isO8IGuY4fKfymKaPWaJTk1ZVePRZVVWwG+OATk
	 WlMNP7l1UEzlvzqXkhKEY4MNz1n3TBPD3qgDyDFukkKgqNTUNk39XwIiWpGI1L3X1s
	 VY9JCyAdQPyNQ==
Message-ID: <sashiko-outbox-280835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] slimbus: qcom-ngd-ctrl: Serialize system sleep with
 SSR/PDR handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Gao" <gyf161023@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221012340.24138-6-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
 <20261221012340.24138-6-gyf161023@gmail.com>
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
Date: Mon, 21 Dec 2026 01:38:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] slimbus: qcom-ngd-ctrl: use pm_sleep_ptr() and pm_ptr() for
  sleep PM ops
--

commit a1053413fb5c10cadccb0d1d70e145d83c425ca1
Author: Yifei Gao <gyf161023@gmail.com>

slimbus: qcom-ngd-ctrl: Serialize system sleep with SSR/PDR handling

This commit moves ngd_up_work to system_freezable_wq and adds system sleep
callbacks that hold ssr_lock around pm_runtime_force_suspend() and
pm_runtime_force_resume().

> diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-c=
trl.c
> index 317473c1a5feb..ea72f29a4a228 100644
> --- a/drivers/slimbus/qcom-ngd-ctrl.c
> +++ b/drivers/slimbus/qcom-ngd-ctrl.c

[ ... ]

> @@ -1834,9 +1834,33 @@ static int __maybe_unused qcom_slim_ngd_runtime_su=
spend(struct device *dev)
>  	return ret;
>  }
> =20
> +static int __maybe_unused qcom_slim_ngd_suspend(struct device *dev)
> +{
> +	struct qcom_slim_ngd_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* Serialize against the SSR/PDR down teardown */
> +	mutex_lock(&ctrl->ssr_lock);
> +	ret =3D pm_runtime_force_suspend(dev);
> +	mutex_unlock(&ctrl->ssr_lock);
> +
> +	return ret;
> +}
> +
> +static int __maybe_unused qcom_slim_ngd_resume(struct device *dev)
> +{
> +	struct qcom_slim_ngd_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	mutex_lock(&ctrl->ssr_lock);
> +	ret =3D pm_runtime_force_resume(dev);
> +	mutex_unlock(&ctrl->ssr_lock);
> +
> +	return ret;
> +}
> +
>  static const struct dev_pm_ops qcom_slim_ngd_dev_pm_ops =3D {
> -	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
> -				pm_runtime_force_resume)
> +	SET_SYSTEM_SLEEP_PM_OPS(qcom_slim_ngd_suspend, qcom_slim_ngd_resume)

[Severity: Low]
Should qcom_slim_ngd_dev_pm_ops use SYSTEM_SLEEP_PM_OPS() (and
RUNTIME_PM_OPS()) instead of the legacy SET_SYSTEM_SLEEP_PM_OPS() with
__maybe_unused, and wrap qcom_slim_ngd_driver.driver.pm with
pm_ptr(&qcom_slim_ngd_dev_pm_ops)?

Wrapping the sleep callbacks with pm_sleep_ptr() (via
SYSTEM_SLEEP_PM_OPS()) and the ops pointer with pm_ptr() allows the
compiler to drop the callbacks and dev_pm_ops struct as dead code when
CONFIG_PM_SLEEP or CONFIG_PM is disabled, without needing __maybe_unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221012340.2413=
8-1-gyf161023@gmail.com?part=3D5
