Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981409;
	b=NO8oc4h5Wzt899Ft3jgkvoKXQ1SoCY9GPSzBZU+59O239WTsnozC2mufZmMatcrf5y9q
	 /Qa3vI8J/2dVy1mzjYvDq944nZn/wYyGf8QgfxPhanpwpgqSJiShi3JdEJ0YnxwwtLaLM
	 vwk07YwJe/R5kVdrIYC+AhRrlLD0jeuY2CQgX1f5htm0KT1bm6vnSPKHbE3tIfyV3yHwt
	 YVBPK4SRyCD5m+O7BKyRMq8vs4EMqGnQN+bG0qieYwaVCReVm9ixljKDXlx6qKhJESgud
	 aYX7o0BgajCoP7fflSrUen7j3PQMgdfzX+veq5RLUY7feoxkRb7vvLdPh58hIB2IYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v4jW1y7ftBhg81nnh3Uq/uii7qkinGPtNlXqRbU/TzI=;
	b=3Z1vCOU12tU4JguDlfHW6rGz1PCTVJKJmsl/zV5tNsWrPGJilJEvdCZvIseqOqVfuYYu
	 JN2sgop9RZGvhiBWjZs75v3cIVchr7X8/5Snwe/0TjvwPpGmpAQqwyoHLd9Y5Lj/dHtqy
	 nts5AStiHl1z16vqhurkxnoI5HRbZcwBnvzI7/tH759wQZ09oPwubU+NdqD1N88XxU+94
	 ZeCDUHyW65NpmxpnCU+F0sB4PwjcFHEMutcwWHZWqGHrSGPy1E1mMmtNK4J0ZwWXCaYLS
	 IbkiBQ58So36YJVMOOlGdI+Z9xFCcOXoOX6kkwiQS1wWbSJXoJkWcXIiPYkhS71ULOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDlraEwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18C0606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 19:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDlraEwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926841F000C1;
	Sun, 29 Nov 2026 19:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981408;
	bh=v4jW1y7ftBhg81nnh3Uq/uii7qkinGPtNlXqRbU/TzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDlraEwh6unvUHUh3h+suYG3nnR3RkigufjzFgmZ0GUmo7yN9wlAk5lr+ZWztIEug
	 29Y+oiNZLz863Zl2+5Yy9onfoQ/N4Mr+NJh1EKgXcgaA6PsRjt36qKu961wDVmswrk
	 h2WOPsEbYMxoBNLsJwokiqdc0OawYKCw/oWU1/g4LZwMOKMMntxBHQNh9c1TG6rfmw
	 wongzbNNyhbChlrjkrIsSzShE/sm9DIkelEV8TBZaX2QlSIWr795wLISK5mn4Bpi+S
	 GqkmuAyEHQkzj62SuqiF4SuftynyO18EPiYGF1YWD1eAZl0ad5+YnwLxjpt0ppdfM+
	 ZugSjy5wJGHSg==
Message-ID: <sashiko-outbox-239980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] soundwire: qcom: handle interface clock failure on
 runtime resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
References: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:43:28 +0000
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
- [Medium] soundwire: qcom: pm_runtime_disable() called after
  sdw_bus_master_delete()
--

commit 0bb49a0cfd730102126279a4ada1a6ea8640b778
Author: Jiawen Liu <liu1298662399@gmail.com>

soundwire: qcom: handle interface clock failure on runtime resume

This commit checks the return value of clk_prepare_enable() in
swrm_runtime_resume() and updates qcom_swrm_remove() to disable runtime PM
and only disable the interface clock if the device is not runtime
suspended.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index a4cb62897192e..0274957d1e48a 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c
> @@ -1787,7 +1787,9 @@ static void qcom_swrm_remove(struct platform_device=
 *pdev)
>  	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(&pdev->dev);
> =20
>  	sdw_bus_master_delete(&ctrl->bus);
> -	clk_disable_unprepare(ctrl->hclk);
> +	pm_runtime_disable(ctrl->dev);
> +	if (!pm_runtime_status_suspended(ctrl->dev))
> +		clk_disable_unprepare(ctrl->hclk);
>  }

[Severity: Medium]
Should pm_runtime_disable(ctrl->dev) be called before
sdw_bus_master_delete(&ctrl->bus)?

__device_release_driver() drops its runtime PM reference via
pm_runtime_put_sync() before calling qcom_swrm_remove(), so ctrl->dev
enters remove with usage_count =3D=3D 0 and runtime PM still enabled.  While
sdw_bus_master_delete() unregisters active child slaves,
pm_runtime_reinit() decrements ctrl->dev->power.child_count and queues an
async runtime suspend on ctrl->dev (or the autosuspend timer can fire):

CPU0                                    CPU1 (pm_wq)
qcom_swrm_remove()
  sdw_bus_master_delete(&ctrl->bus)
    device_for_each_child(...,
                          sdw_delete_slave)
      device_unregister(&slave->dev)
        ...
          pm_request_idle(ctrl->dev)
                                        swrm_runtime_suspend()
                                          sdw_bus_prep_clk_stop(&ctrl->bus)
                                            list_for_each_entry(slave,
                                              &bus->slaves, node)
      list_del_init(&slave->node)
      put_device(&slave->dev)               <-- list corruption / UAF
  pm_runtime_disable(ctrl->dev)

Calling pm_runtime_disable(ctrl->dev) before sdw_bus_master_delete()
matches the reverse of qcom_swrm_probe() and waits for any in-flight
runtime PM transitions before tearing down the bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179598033513.2.3324=
784559138164822.pattern-ext-053.3@gmail.com?part=3D1
