Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248469;
	b=ighqAtgaxGPJ8OSTytilJmMXoUoNSppVItyq31E0JeJ/MPrCDl9Tu/oFbjsNO3Kx4zT+
	 a6mMMbccDDG5x7Dh7oLXkIjWXX99xFA75YONlSv2Ffes6q4ai37fdn6GbN/x5Kc3rrt/4
	 7hA5g20uHbEWJnHsWwb3icrPILwJuVqBSEaUQ68qGiMCGqG2Wd2SOyfjEy0+bJGJG3so4
	 eqsHOi4R0Vkjx6LOsjFXNmPHlriDExWWGmxH5Vm64cXDWhhSZc+tiSzhb8FkqeEDRUc50
	 bmS0VzkgYG4sCY5nlYRfHoq4W7o5lfZ+O+AHWzFaM13VqZneILY512VN7PVbk7LlAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9VGcP/Wd7bXvUgDCgytHl119gLJduXPw2cptMk9QGIs=;
	b=YdtN5Zd7lNIj4JnHVLmhdxRfnYti1CkhdI21OcTHvVYxq6wKv29lUOXBO/rWAOWEUL0H
	 sda8Bbbnv48+GYIs4JP1hDxpvH6qCbCoerIElwXWLSAAMwxszSm/xTImUUnY2FAZ5epBx
	 zg83+nQrVwoYJWk+GsLxTZtXbF+PkQrxi/Z0EEE71UrvMQnjlHS+DsiJITVvjlXdIgADW
	 wu/1Uc6jtR/UXPhMfxXBvc5HGbPfxf0iElmuw35pTrEk3hcmABSR4+w//OoZK5JMEn/RF
	 OfZ5NGpUbStjHPg9/mewrbeBaO0kc/i511bizPPwvH9LtUt3zo5fBVXd4znvx0AizMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajKFQ793;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BC606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajKFQ793
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98EB11F00936;
	Mon, 14 Dec 2026 11:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248469;
	bh=9VGcP/Wd7bXvUgDCgytHl119gLJduXPw2cptMk9QGIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ajKFQ793VwF0ZJC+TgE7d/Xq0XeLjk87uZzZ47k1qwpt3fVAEBidaBf9zG13BfCac
	 ACAi8HqhIsQvUy3u9xBGAeMDMbkoWqXJYemN26l0Z72G7hOTHIewOQXd5j6OCRRlJ2
	 cZ/uyXBezKtGiIvN+RuWFT/POMuQKb7FSzfEYBJFKFYhuawS4UCnF8mheQw7ndxn62
	 n1QViBfdWcYJF9ukNLSn7K6ODI5DMK4M8bHE6XumPr5hT7Egox1GaxyJznpIyukIBR
	 jC48VQgBNAxuNvQ6vTIFbp7oSXFTK4fpKGa920NyYNf4uTBa1OltYD29L7VNebxo+m
	 4U/N3ktqWb7iQ==
Message-ID: <sashiko-outbox-268458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] soundwire: qcom: dispose IRQ mappings on controller
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ajay Kumar Nandam" <ajay.nandam@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
References: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:41:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] soundwire: qcom: unbind runtime PM race causes NULL deref after
  IRQ disposal
- [High] soundwire: qcom: IRQ disposal races with regmap_irq_thread() on
  wcd9340
- [Medium] soundwire: qcom: IRQ disposal masks DT trigger mismatch and
  misdiagnoses leaks
--

commit 9ca3c39150065cfb18ec755cfbb8243954226744
Author: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

soundwire: qcom: dispose IRQ mappings on controller unbind

This commit registers a devm action to call irq_dispose_mapping() for the
primary and wake IRQs obtained via of_irq_get(), and rejects a 0 return from
the primary of_irq_get().

> During an ADSP restart, repeated controller remove/probe cycles leave
> mappings from earlier controller instances behind, on both the
> primary and wake IRQs.
>
> Add a devm_add_action_or_reset() disposal action right after each
> successful of_irq_get(), so a later probe failure or a normal
> remove() disposes the mapping exactly once. This mirrors how the
> SoundWire IRQ helper already releases a peripheral's mapping in
> sdw_irq_dispose_mapping().

[Severity: Medium]
Does repeated remove/probe actually leak IRQ mappings, or is this disposal
action masking a DT trigger-type mismatch?

of_irq_get() calls irq_create_of_mapping() -> irq_create_fwspec_mapping(),
which reuses an existing virq from irq_find_mapping() whenever the trigger
type matches or is IRQ_TYPE_NONE.  Repeated remove/probe cycles do not
accumulate leaked mappings.

On Qualcomm SoC DTSIs (such as hamoa.dtsi), the primary interrupt is
IRQ_TYPE_LEVEL_HIGH, while qcom_swrm_init() configures pulse mode and
qcom_swrm_probe() requests IRQF_TRIGGER_RISING.

On first probe, __irq_set_trigger() overwrites the descriptor's trigger
type to IRQ_TYPE_EDGE_RISING.  On re-probe, irq_create_fwspec_mapping()
sees the mismatch against the DT trigger type and returns 0.

Calling irq_dispose_mapping() on unrefcounted mappings from external system
domains (GIC, PDC, WCD934x MFD) hides this mismatch instead of resolving
it.  Unlike sdw_irq_dispose_mapping(), which manages virtual IRQs inside the
SoundWire bus's own private irq_domain, consumer drivers should not tear
down shared external domain mappings.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index ad28a0fa345df..c13914703ba8f 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c
> @@ -1825,6 +1825,12 @@ static int qcom_swrm_multi_master_setup(struct qco=
m_swrm_ctrl *ctrl)
>  	return ret;
>  }
> =20
> +/* devm_request_threaded_irq() frees the handler, not this mapping. */
> +static void qcom_swrm_dispose_irq_mapping(void *data)
> +{
> +	irq_dispose_mapping((unsigned long)data);
> +}
> +
>  static int qcom_swrm_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
> @@ -1879,11 +1885,16 @@ static int qcom_swrm_probe(struct platform_device=
 *pdev)
>  	}
> =20
>  	ctrl->irq =3D of_irq_get(dev->of_node, 0);
> -	if (ctrl->irq < 0) {
> -		ret =3D ctrl->irq;
> +	if (ctrl->irq <=3D 0) {
> +		ret =3D ctrl->irq ? : -EINVAL;
>  		goto err_init;
>  	}
> =20
> +	ret =3D devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
> +				       (void *)(unsigned long)ctrl->irq);
> +	if (ret)
> +		goto err_init;

[Severity: High]
Can disposing ctrl->irq race with the parent regmap_irq_thread() on wcd9340
and cause a NULL pointer dereference or irq_desc use-after-free in
handle_nested_irq()?

CPU0 (unbind / wcd934x_slim_remove)   CPU1 (regmap_irq_thread)
                                      read status_buf
                                      regmap_write() ack (sleeps)
mfd_remove_devices()
  devres_release_all()
    free_irq(ctrl->irq, ctrl)
      __synchronize_irq(child_desc)
    qcom_swrm_dispose_irq_mapping()
      irq_dispose_mapping(ctrl->irq)
        irq_domain_disassociate()
        irq_free_desc()
                                      irq_find_mapping() -> 0
                                      handle_nested_irq(0)
                                        irq_to_desc(0) -> NULL
                                        &desc->lock  <-- NULL deref

On sdm845-wcd9340, ctrl->irq is a nested threaded IRQ from the parent
wcd9340 regmap-irq domain.  During wcd934x_slim_remove(),
mfd_remove_devices() unbinds the SoundWire child before parent devres runs
regmap_del_irq_chip(), so regmap_irq_thread() is still active.

free_irq() only synchronizes the child irq_desc, not the parent
regmap_irq_thread(), which may be sleeping in SLIMbus regmap_write() acks
before dispatching handle_nested_irq().

Once irq_dispose_mapping() disassociates and frees the descriptor via RCU,
handle_nested_irq() either dereferences a NULL desc (it does not NULL-check
irq_to_desc()) or sleeps in might_sleep() outside an RCU read-side section
while delayed_free_desc() frees desc.

[ ... ]

> @@ -1950,6 +1961,11 @@ static int qcom_swrm_probe(struct platform_device =
*pdev)
> =20
>  	ctrl->wake_irq =3D of_irq_get(dev->of_node, 1);
>  	if (ctrl->wake_irq > 0) {
> +		ret =3D devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
> +					       (void *)(unsigned long)ctrl->wake_irq);
> +		if (ret)
> +			goto err_clk;
> +
>  		ret =3D devm_request_threaded_irq(dev, ctrl->wake_irq, NULL,
>  						qcom_swrm_wake_irq_handler,
>  						IRQF_TRIGGER_HIGH | IRQF_ONESHOT,

[Severity: High]
Can disposing ctrl->wake_irq and ctrl->irq during devres teardown race with
runtime PM on unbind and cause a NULL pointer dereference in
swrm_runtime_suspend()?

CPU0 (__device_release_driver)        kworker (pm_runtime_work)
pm_runtime_put_sync(dev)
  (arms autosuspend)
qcom_swrm_remove()
  (leaves runtime PM enabled)
device_unbind_cleanup()
  devres_release_all()
    qcom_swrm_dispose_irq_mapping()
      irq_dispose_mapping(wake_irq)
                                      swrm_runtime_suspend()
                                        disable_irq(ctrl->irq)
                                        irq_get_irq_data(wake_irq) -> NULL
                                        irqd_irq_disabled(NULL)
                                          <-- NULL deref
  device_set_driver(dev, NULL)

qcom_swrm_remove() only calls pm_runtime_disable() for
QCOM_SWRM_MM_DEPENDENT controllers, leaving runtime PM enabled on primary
and standalone controllers.  device_unbind_cleanup() runs
devres_release_all() while dev->driver is still set.

Once qcom_swrm_dispose_irq_mapping() removes ctrl->wake_irq and ctrl->irq
from sparse_irqs, a concurrent swrm_runtime_suspend() (or
swrm_runtime_resume()) operates on the disposed ctrl->irq and passes NULL
from irq_get_irq_data(ctrl->wake_irq) directly to irqd_irq_disabled().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sdw-qco=
m-irqmap-v2-1-e536d60c78db@oss.qualcomm.com?part=3D1
