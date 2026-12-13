Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172445;
	b=mm+nsfdswDaV9qqpE+Adx0z6sb5TWSWsg7h+kG0hcUZ80kbRt/AUaNTWfWTV7abGUFhh
	 4zekHqFvE2N14OrSjuIulJ3maH1azsatCSlYsw0CTshHAKkcYQuySWv5JKmwmVTrU4fbl
	 06/cOwkyRUuUxrmy78tW1aqvnLboIadiYD2HT6CWh/6W1lw/O/uBh8Dqm0XAe+Fz0VeOj
	 qEU5JPzzbABCnZnMXJdXZaAnuG7PdXdjCupaRjcpryIWOaHcVZ1Ecrlk0r23mplYcIt+v
	 Fn/FAEqypQubZGp53vmQ7LqWfT+QGWkXkVzgvph44NDqkJ8MZMuAzauc006/uMLwy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172445;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j8UrhSQmtuGgW6g4ut9Z3MeYOoORZg/pdssplt4WSj4=;
	b=2OI/qO7Q+cvPj98Qt7KoY57uP/gH7+iI9NN71ukxrPtM04xuvuJpOubS7PRkrhrypEN0
	 G0sudy3zkmpOv1PB5zt11BObGCv9CBZcH5DJ5vdAuWToxE/HPOy23YpPpeBANNuZHY7Fh
	 N57/6Zx7HhhtcCowbhH0zkTRJ55k3AQ6lkpUDIPQ9E1cmflo8EDp0OD73oicxZ3hkv5q9
	 m3Dn6wnSXtZ/FZzzscolEpllabJfNxI1hzdWuPhFjkf61m/LBsFsvHSa+ZsfQJ3XXvmLQ
	 quojxh88C+egtMWQnB3RVoM5Ar22/VuwDLGRChVwi2PxfiHiXqGuZzqWKdWcT0M89Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzkPCMlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48019606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 14:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzkPCMlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D372F1F01562;
	Sun, 13 Dec 2026 14:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172444;
	bh=j8UrhSQmtuGgW6g4ut9Z3MeYOoORZg/pdssplt4WSj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YzkPCMlSq1sSF58yyxc35M2mLQh91bg+tAalZURwYVlUMt9SCNdQfH3jhphfsmxtS
	 zSHpzkZ8B2wD8OOg5E/pbvzgl10lSXJsxmGIwccoHXjh+oo++pcubZh082Pt0Xkzsn
	 ILk4WMl7ernGh2pnMte/SrcfwdRXVG1SyNPq/muJxrnWPdRjRrtxeHKMRZ87ntSF5V
	 QNXI5OC8gVZdvEYU9SneRKtkYTo78DThimYKW8H2F8HufbM9N+Qrwwz53pwpIUt3r3
	 WpICi5++HNhLpFPT7g3YaRxewevcuc5Bk/Oker+MhFaPpeSEpkVnxO6m3TrO4r8AxC
	 plMg8eBXFu3Bg==
Message-ID: <sashiko-outbox-266866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: sma1307: unregister component in i2c remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
 <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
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
Date: Sun, 13 Dec 2026 14:34:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: sma1307: cancel check_fault_work before unregistering
  component
- [Low] ASoC: sma1307: inaccurate devres ordering description in commit
  message
--

commit ffa08ae1faaf99bf9e1b0ed52132dabad1cdcad9
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: sma1307: unregister component in i2c remove

This commit switches sma1307 from devm_snd_soc_register_component() to
snd_soc_register_component() and unregisters the component in
sma1307_i2c_remove().

> sma1307_i2c_remove() only cancels the fault work and never unregisters the
> ASoC component.  The i2c core releases every devres entry attached to the
> client device right after ->remove() returns (devres_release_group() in
> i2c_device_remove()), before the component devres action runs.

[Severity: Low]
Is this description of the devres ordering accurate?

i2c_device_probe() leaves client->devres_group_id open, so
devm_snd_soc_register_component() adds devm_component_release() to that
group.  devres_release_group() runs devm_component_release() in reverse
order after freeing the newer sma1307_setting_loaded() devm_kzalloc()
buffers.

> diff --git a/sound/soc/codecs/sma1307.c b/sound/soc/codecs/sma1307.c
> index 8b6ba2d3d8351..e24d9d19f4f0b 100644
> --- a/sound/soc/codecs/sma1307.c
> +++ b/sound/soc/codecs/sma1307.c

[ ... ]

> @@ -2030,6 +2030,7 @@ static void sma1307_i2c_remove(struct i2c_client *c=
lient)
>  	    (struct sma1307_priv *)i2c_get_clientdata(client);
> =20
>  	cancel_delayed_work_sync(&sma1307->check_fault_work);
> +	snd_soc_unregister_component(&client->dev);
>  }

[Severity: Medium]
Can check_fault_work be re-queued during snd_soc_unregister_component()
and run after devres_release_group() frees sma1307 and sma1307->regmap?

In snd_soc_card_cleanup_resources(), snd_soc_flush_all_delayed_work() runs
after snd_soc_dapm_shutdown().  It flushes snd_soc_close_delayed_work(),
which calls snd_soc_dapm_stream_event() -> dapm_power_widgets() without
checking card->instantiated.

If a dirty widget on a complete path through AMP Power is powered back up
there, SND_SOC_DAPM_POST_PMU runs sma1307_startup() and queues
check_fault_work with no later PRE_PMD or cancel_delayed_work_sync():

CPU0                                  kworker
sma1307_i2c_remove()
  cancel_delayed_work_sync(...)
  snd_soc_unregister_component()
    snd_soc_card_cleanup_resources()
      snd_soc_dapm_shutdown()
      snd_soc_flush_all_delayed_work()
        snd_soc_dapm_stream_event()
          dapm_power_widgets()
            sma1307_startup()
              queue_delayed_work(...)
devres_release_group()
  /* frees sma1307 and regmap */
                                      sma1307_check_fault_worker()
                                        regmap_read(sma1307->regmap, ...)
                                          <-- use-after-free

Cancelling check_fault_work before snd_soc_unregister_component() also
disables thermal and fault monitoring while snd_card_disconnect_sync()
waits for open ALSA files to close and the amplifier stays powered on.

Unregistering the component before calling cancel_delayed_work_sync()
avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213141618.3543=
611-1-haojiang@stu.pku.edu.cn?part=3D1
