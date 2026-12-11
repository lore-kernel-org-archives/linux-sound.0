Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989204;
	b=zkIgr1N9RsrK5olt4yTmxLP54afdiBLfuIS3OdB7qDVCoOAtWzxmOS775PSJDnnPSYDt
	 Qa0DhlTIM+TGrfUA6qrIAucB4TrDrSEUXrU8o0mLmfdg5Yin4X+yNGng6yW/mSBNzkeKs
	 jEg8zXv/LWwE6+u4D+xNNfI8YN9hxobFIYB+DVyIlq/18dcxpJHxDPk3jwxDDr7l7kDw/
	 3iMv23slTPjI8BfiIeISyLkXS1SWDd4dKUrM6dRkTBhe0+wC6yqZNXMmQeW0/JadTO7GA
	 DGZr+OgtubMmA6eFvBMSj/qVt+02IssEgR4+JGYspWC8xrfmZ8+jN5v2iTO7uYMVMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JHSrLOd4la+YPAQpHvCUSAVtkgzxYrwVzVMxxRU2G2w=;
	b=qx4cw3FeyO/7yOLZmlq9Huda2u+pQ8LtYxAZm/AkXVmVf23PD9rquICiJpujPTjkgy+h
	 BeCw3U7m5AGjOKtaGIwE/wQOtTjYwp+06dvhXcLm3SP0ieZfIa2BIS59blj5JQXWudewM
	 p+h8T9+O7YRJr7CWA7wvMzK2Hzc0HwDiOXWBml9zLd6aCHVKluzhhx7JQYs4hICStHflB
	 zqubcmR9Act/aMo+alxmFlFYWUzRbp72cpV5sm/HhTX7hJLT2ZiyLPdSlXngV85kuClpt
	 ExM+44Ef9se7LnOMV/E8VVozJPSGYcPan6q1e0wKRTAnoAQPSx2Wqa+QadXCxVdtACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWZU+i79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7E5606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWZU+i79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C97C1F0092B;
	Fri, 11 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989203;
	bh=JHSrLOd4la+YPAQpHvCUSAVtkgzxYrwVzVMxxRU2G2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lWZU+i79ZXQaWQnEvPm3r8RZ31D5TpfZHnUjRR4c/H0EgUBF0zfGkDbvpZe0n1Inh
	 +1O9LuwWNW6jNl75440hMG/yQvgyj7t3tbYd/GLDdQml3edMAisOJNebKULiNjk+Nj
	 hdivyaKTSYP9gIkgOV8NgsEi8MPVSDqBtwc77mmjL3jMvplx0cqzk+2Tj4RByLH50L
	 I2cbTOs6UnXpycYgWUKujbtCHDjo0syh2cZDSHqY9493h5INk8DufdlQHO5gLyxFWL
	 k/Vzivk8XlcZWX48EzMi790PYAMFMXLG2dwTyA1R8Az2XUFygtjk6FOyvtIbU182c7
	 Wg77nHVJ3eE9Q==
Message-ID: <sashiko-outbox-263287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] soundwire: mediatek: add machine selection tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-7-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-7-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:40:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: mediatek: unpinned slave pointers in
  mtk_sdw_get_peripherals()
- [Low] soundwire: mediatek: split __free(kfree) init in
  mtk_sdw_set_subsystem_id()
- [Low] soundwire: mediatek: wrong format specifier and missing newline
  in logs
--

commit e3e76689c6fce63a84201cd41531ade0cf3d9278
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add machine selection tables

This commit adds the codec-combination tables used to select the ASoC
machine driver for enumerated MediaTek SoundWire peripherals, and reads
the OEM subsystem ID from ACPI _SUB into the machine parameters.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-mach.c b/drivers/soundwir=
e/mediatek/mtk-sdw-mach.c
> new file mode 100644
> index 0000000000000..e8a9bfcfcb80a
> --- /dev/null
> +++ b/drivers/soundwire/mediatek/mtk-sdw-mach.c

[ ... ]

> +static void mtk_sdw_log_peripheral(struct device *dev,
> +				   struct sdw_slave *slave)
> +{
> +	dev_info(dev,
> +		 "[%d] class=3D0x%02x mfg=3D0x%04x part=3D0x%04x uniq=3D0x%x ver=3D0x%=
x\n",
> +		 slave->bus->link_id, slave->id.class_id, slave->id.mfg_id,
> +		 slave->id.part_id, slave->id.unique_id, slave->id.sdw_version);
> +}
> +
> +static struct sdw_peripherals *mtk_sdw_get_peripherals(struct mtk_sdw *m=
st)
> +{
> +	struct sdw_peripherals *peripherals;
> +	struct sdw_slave *slave;
> +	struct sdw_bus *bus;
> +	int max_peripherals_num;
> +	int i, idx =3D 0;
> +
> +	max_peripherals_num =3D mst->num_links * SDW_MAX_DEVICES;
> +
> +	peripherals =3D kmalloc_flex(*peripherals, array, max_peripherals_num,
> +				   GFP_KERNEL);
> +	if (!peripherals)
> +		return NULL;
> +
> +	for (i =3D 0; i < mst->num_links; i++) {
> +		if (!mtk_sdw_link_enabled(mst, i))
> +			continue;
> +
> +		bus =3D &mst->links[i].core.bus;
> +		mutex_lock(&bus->bus_lock);
> +		list_for_each_entry(slave, &bus->slaves, node) {
> +			if (idx >=3D max_peripherals_num) {
> +				dev_warn(mst->dev, "slave count exceeds capacity, truncating");
> +				break;
> +			}
> +			peripherals->array[idx++] =3D slave;
> +			mtk_sdw_log_peripheral(mst->dev, slave);
> +		}
> +		mutex_unlock(&bus->bus_lock);
> +	}
> +	peripherals->num_peripherals =3D idx;
> +
> +	return peripherals;
> +}

[Severity: Low]
Should mtk_sdw_log_peripheral() use %u for slave->bus->link_id since
struct sdw_bus.link_id is an unsigned int?

Also, the dev_warn() call in mtk_sdw_get_peripherals() is missing a
trailing '\n'.

[ ... ]

> +static void mtk_sdw_set_subsystem_id(struct mtk_sdw *mst,
> +				     struct snd_soc_acpi_mach *mach)
> +{
> +	struct device *devs[] =3D { mst->dev, mst->afe_dev };
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(devs); i++) {
> +		const char *sub __free(kfree) =3D NULL;
> +		u32 val;
> +
> +		if (!ACPI_HANDLE(devs[i]))
> +			continue;
> +
> +		sub =3D acpi_get_subsystem_id(ACPI_HANDLE(devs[i]));
> +		if (IS_ERR(sub)) {
> +			sub =3D NULL;
> +			continue;
> +		}

[Severity: Low]
This isn't a bug, but per the Cleanup API conventions, can sub be
defined and initialized in a single statement after the ACPI_HANDLE()
check rather than initialized to NULL at the top of the loop?

Also, resetting sub =3D NULL on IS_ERR(sub) is unnecessary because
DEFINE_FREE(kfree, ...) already guards against ERR_PTR values with
IS_ERR_OR_NULL().

[ ... ]

> +struct snd_soc_acpi_mach *mtk_sdw_machine_select(struct mtk_sdw *mst)
> +{
> +	struct sdw_peripherals *peripherals;
> +	struct snd_soc_acpi_mach *mach;
> +	const struct snd_soc_acpi_link_adr *link;
> +
> +	peripherals =3D mtk_sdw_get_peripherals(mst);
> +	if (!peripherals)
> +		return NULL;
> +
> +	if (!peripherals->num_peripherals) {
> +		dev_dbg(mst->dev, "no SoundWire peripherals enumerated\n");
> +		kfree(peripherals);
> +		return NULL;
> +	}
> +
> +	for (mach =3D mtk_sdw_machines; mach->link_mask; mach++) {
> +		for (link =3D mach->links; link && link->num_adr; link++) {
> +			if (!snd_soc_acpi_sdw_link_slaves_found(mst->dev, link,
> +								peripherals))
> +				break;
> +		}

[Severity: Medium]
Can snd_soc_acpi_sdw_link_slaves_found() hit a use-after-free on the
struct sdw_slave pointers collected by mtk_sdw_get_peripherals()?

mtk_sdw_get_peripherals() snapshots raw struct sdw_slave pointers from
bus->slaves and drops bus->bus_lock without pinning them.  In commit
"soundwire: mediatek: add platform driver", mtk_sdw_probe() enables
slave IRQs and starts the links before calling mtk_sdw_machine_select(),
so mtk_sdw_slave_status_work() can run concurrently and add an
unmatched peripheral via sdw_program_device_num() -> sdw_slave_add().

CPU0 (mtk_sdw_probe)              CPU1 (kworker)
                                  mtk_sdw_slave_status_work()
                                    ... -> sdw_slave_add()
                                      mutex_lock(&bus->bus_lock)
                                      list_add_tail(&slave->node, ...)
                                      mutex_unlock(&bus->bus_lock)
mtk_sdw_get_peripherals()
  mutex_lock(&bus->bus_lock)
  peripherals->array[idx++] =3D slave
  mutex_unlock(&bus->bus_lock)
                                      device_register(&slave->dev) fails
                                      mutex_lock(&bus->bus_lock)
                                      list_del(&slave->node)
                                      mutex_unlock(&bus->bus_lock)
                                      put_device(&slave->dev) -> kfree()
snd_soc_acpi_sdw_link_slaves_found()
  peripheral->bus->link_id  <-- use-after-free

Note that taking get_device(&slave->dev) under bus->bus_lock would not
be safe either, since sdw_slave_add() publishes slave on bus->slaves
before device_register() initializes its kobject refcount.  Selecting
the machine before enabling IRQs and starting link hardware (as Intel
does), or holding bus->bus_lock across collection and matching, would
prevent sdw_slave_add() from freeing the slave while it is in use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D6
