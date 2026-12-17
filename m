Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506110;
	b=EHfBRKm9p8efqB4Qo0QID+gsioZ/j96z16O3q1F8OuNh8Iakba9B1+QYpPg0yeiLd8GM
	 hqirGfPOI0kSL8ZgnNiAaefH22aBsf5cQj9iDFBc4oOC3eSh4An8MImyXH/IHpNhC73va
	 O2CHF+3r6OqrZOmBHyPtLIk+pBqfinQshVBKe5SblhAON9F8pEoW46TdhBAbM2bfBE72/
	 irCGJdBkV3LAO3WNuM/uqF8LvTgpK55NrjiRBL705jGXKPiOTt4R+d/guHAE5zcc2c/6b
	 J+/cnuNwmvciQ/u8PIWDTaWs7sat3Jxw6AVVyK8dfc2aMSvWi2AbBoE01fvUVoc82Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qqTTuH8B2fiRQkyrlxEz6S3/cUstR4FxNohRHNtTJFw=;
	b=aVhSrWSteiovmf5iW4m7KMj5n0K4rF/eM5ELEQa6sFxlhi19T/93Q7OHVyuZ03hbtLZu
	 2K3/oCSmEBA7QPZ9MG5POPH5bvgRJ8XT+GUu/pLVzK+AMq/8DLJDiu0IDGRmHxUMotx3u
	 G5uYuxeGwP1YkQp1/zkqA3t7UlmXg34xSHBxm57fx3nMlIUZJikUTL5jHyt4YlIQrMjZf
	 NCKoM4Az2zxcDNTRgsTQh1zCa0vysCc1KJX1Xc2ToAKm9zoR1czf04C2NVSMV6gdk6nNC
	 yDmF8nZBzLuuOeN8Yay7d1iQrcqnvGVKA1OE07EjlZjQueUz+6kWiQeqib/tKm5AxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO2E2kFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1493606A333
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO2E2kFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4E71F01564;
	Thu, 17 Dec 2026 11:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506110;
	bh=qqTTuH8B2fiRQkyrlxEz6S3/cUstR4FxNohRHNtTJFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gO2E2kFhfcurz5ACzxbsetT/3MXQZwSaDyyQqORMbkXAVaq/vxYDegXSXQQyKd0/N
	 lDcf7/tEV/7yTGvopZlkJOt8sfhAooSsaa7IMHS1xFtpd+OFvDbGMa0zojIJEWHVqa
	 8PWIX+a9yFXDbi8W/x6e/4BR5IW2u5iNKA6dW16x94pICn3hFsbBwxMLk6DvQLIep2
	 LOdUXCrNNCrxHUClZ3U7HaZt9if4jyErBl/4183XG28muM4wxdjPdV4aPhjXz6+Wky
	 rNJ9iafrkyc/8KgbR9Mqei1hV8bSspFAb6VHeUrXcJmKCLbzuOs443GUyyDZjW6Cja
	 4vkiiNI7Wtjpg==
Message-ID: <sashiko-outbox-275110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 13/23] soundwire: amd: defer dev_set_drvdata() until
 after INIT_WORK()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-14-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-14-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:15:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: missing barrier between INIT_WORK() and
  dev_set_drvdata()
--

commit 1c327ec5fbb9813e42ba67252ba78c0dbd893125
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()

This commit moves dev_set_drvdata() after both INIT_WORK() calls in
amd_sdw_manager_probe() to avoid exposing the driver data before the
work structs are initialized.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index b3ac32cfdaa17..08790454a9197 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1254,9 +1254,9 @@ static int amd_sdw_manager_probe(struct platform_de=
vice *pdev)
>  		sdw_bus_master_delete(&amd_manager->bus);
>  		return ret;
>  	}
> -	dev_set_drvdata(dev, amd_manager);
>  	INIT_WORK(&amd_manager->amd_sdw_irq_thread, amd_sdw_irq_thread);
>  	INIT_WORK(&amd_manager->amd_sdw_work, amd_sdw_update_slave_status_work);
> +	dev_set_drvdata(dev, amd_manager);

[Severity: Medium]
Can the compiler or CPU still reorder dev_set_drvdata() ahead of
INIT_WORK() here?

With CONFIG_LOCKDEP and CONFIG_DEBUG_OBJECTS_WORK disabled, INIT_WORK()
initializes work->data, work->entry, and work->func with plain stores,
and dev_set_drvdata() is also a plain store to dev->driver_data.  Since
dev and amd_manager do not alias, nothing prevents reordering them.

CPU0                              CPU1
amd_sdw_manager_probe()
  dev_set_drvdata(dev, ...)
  (reordered before INIT_WORK)
                                  acp63_irq_handler()
                                    mgr =3D dev_get_drvdata(...)
                                    schedule_work(&mgr->amd_sdw_irq_thread)
                                      <-- uninitialized work_struct
  INIT_WORK(...)

acp63_irq_handler() in sound/soc/amd/ps/pci-ps.c (and the SOF handlers
in sound/soc/sof/amd/acp.c) reads dev_get_drvdata() locklessly and
schedules amd_sdw_irq_thread.  If dev->driver_data is seen first,
schedule_work() can corrupt workqueue state or hit a NULL func pointer.

The concurrent plain store and load on dev->driver_data is also a data
race.  Closing this window requires release/acquire ordering (such as
smp_store_release() paired with smp_load_acquire() or READ_ONCE()) or
explicit synchronization with the parent IRQ handler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D13
