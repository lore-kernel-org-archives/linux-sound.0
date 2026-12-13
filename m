Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169121;
	b=k1e1eXFw/uVffJP/AfylPI6AS4XezYSfJVu+PL5xEsEygFkbTZmZrMORB7U9KXqwnaaM
	 IgA28YwLntYq6cLWdtCshbCkRZsQqmX/Dc69ii1PN+bRxSnlxnI9qesaA1TAKosHbapg5
	 7jIz8vRxgnLHu7zZVurvgG0taTYBcqHSs8uye7/tCVKVspu+5hezbWAwNJjGEkkp6O9kF
	 fe7reOVdSPUIxxDsjZp9DmPwOnWiHZXt9K94TsTnUBKUGLD4C0UaSIhv+J38YfgOxm1f+
	 D5KpusCnQ3Ni6qsUnzYQtSAfavlioX33JvCXnEXO6EcPBedkgwKsEbKt4xi/AOgbRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SK13WGupC27lzmrBMbhkNgOZUtQwF9gBeiQgNHogS5U=;
	b=D2RhOj6nMHFMJi+XOs9gUxcdRdp5z/pQzrnOM94mSC6G4Tniy5IDqk9aX4dmtXWR84HA
	 /2lQaBK3ImgKfVJWS8JoEYxEkbwFYJWapswEgCCYeBPXOhD2kWyNsRfRPHmJDMv+jnR/l
	 kd/Rb1XMehMUYSmW1FL3mCpdPW2EVhvSGAq70sZbJk+yRFpKv81/x3+zwGzDYaqSde0py
	 SuCdRuSgl9WSRR+j8ey6l++F0kHcQTYCTHtUDETKqcyM/oRYFd9ST43aH+6mqWsSw3rcG
	 +969J0eFhTkQqndnuOZqxV+ct94EYpYY1zTnFzu7t4nqGg5e/wabFqb5rnuPPrRwyMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UVF/QcHG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D6C606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 13:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVF/QcHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0451F01562;
	Sun, 13 Dec 2026 13:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169120;
	bh=SK13WGupC27lzmrBMbhkNgOZUtQwF9gBeiQgNHogS5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVF/QcHG/oJJI7E7lTaRtyl3TpYreuwVNTLOBWVIp/G5jf7cU+J3OEJq+RBhroA6e
	 BOfoX/ST7GWASMDQ3PkW729d6jDvuFt5k+EEGnHkYiwlFo9NKufCN2T7R1hy3mcJh9
	 nW83JS8jF91jvKfcoqm/EcF3bI7LpW1iFhJFC7dB0KCc7y1elkebJ12IS8b/ZVfw/9
	 UpM6aBCQjZ0kMmasR0rdB+/wqJbvUBUoJsVhd4B9frfDKrTECDIUqXfdGOzL0c5p6R
	 rAz7UmbYtYR90CRihPFVta5SCzxEYTtxipP92utYsKbNLBFKYaooT46sfX5HrTfiD1
	 ulQBhddl0i17Q==
Message-ID: <sashiko-outbox-266825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] soc: qcom: apr: Install GPR callback before client
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Golluscio" <gollusciolorenzo@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-apr-gpr-callback-races-v1-1-64cd546c3a65@gmail.com>
References: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
 <20261213-apr-gpr-callback-races-v1-1-64cd546c3a65@gmail.com>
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
Date: Sun, 13 Dec 2026 13:38:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: apr: unsynchronized drvdata publication race
  during GPR probe
--

commit 89562778adb873a9721bf8b1a81ee39be1e414f9
Author: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

soc: qcom: apr: Install GPR callback before client probe

This commit installs adev->svc.callback under apr->svcs_lock before
calling adrv->probe() and snapshots svc->callback and svc->priv under
gpr->svcs_lock in gpr_do_rx_callback().  If adrv->probe() fails, it
clears adev->svc.callback and flushes apr->rxwq.

> diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> index 55f9b6a4bb76c..bf3181f4d563e 100644
> --- a/drivers/soc/qcom/apr.c
> +++ b/drivers/soc/qcom/apr.c

[ ... ]

> @@ -351,11 +355,21 @@ static int apr_device_probe(struct device *dev)
>  {
>  	struct apr_device *adev =3D to_apr_device(dev);
>  	struct apr_driver *adrv =3D to_apr_driver(dev->driver);
> +	struct packet_router *apr =3D adev->svc.pr;
> +	unsigned long flags;
>  	int ret;
> =20
> +	spin_lock_irqsave(&apr->svcs_lock, flags);
> +	adev->svc.callback =3D adrv->gpr_callback;
> +	spin_unlock_irqrestore(&apr->svcs_lock, flags);
> +
>  	ret =3D adrv->probe(adev);

[Severity: Medium]
Can installing adev->svc.callback before adrv->probe() race with
dev_set_drvdata() on weakly ordered architectures?

In sound/soc/qcom/qdsp6/q6apm.c, apm_probe() initializes apm->wait and
its IDRs, then publishes apm via plain dev_set_drvdata().  Neither
dev_set_drvdata() nor dev_get_drvdata() uses memory barriers, and
apr->svcs_lock is not held across them.

CPU0                                    CPU1 (apr->rxwq)
apr_device_probe()
  adev->svc.callback =3D ...
  apm_probe()
    init_waitqueue_head(&apm->wait)
    dev_set_drvdata(dev, apm)
                                        gpr_do_rx_callback()
                                          apm_callback()
                                            apm =3D dev_get_drvdata(...)
                                            wake_up(&apm->wait)
                                              <-- uninitialized waitqueue

On ARM64, the store to dev->driver_data can become visible to the
apr->rxwq worker before the stores initializing apm->wait or
apm->graph_info_idr.  The same pattern exists in prm_probe() and
prm_callback() in sound/soc/qcom/qdsp6/q6prm.c.

If an unsolicited or stale GPR packet arrives during probe,
apm_callback() can see a non-NULL apm pointer and call wake_up() or
idr_find() on uninitialized fields, causing a NULL pointer dereference
or memory corruption (plus a KCSAN data race on dev->driver_data).

Ordering the driver_data publication with release/acquire semantics, or
letting clients enable their GPR callback after initializing state,
would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-apr-gpr-ca=
llback-races-v1-0-64cd546c3a65@gmail.com?part=3D1
