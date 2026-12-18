Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605193;
	b=jtKvjxrJZNm3GxrqqmbVhViBAHikd6EvI8GPoy86A0Ta6VZI3UKO0Lyng/0TYZWzIGr3
	 tbrLKNoRz/eINv5DaE+nmxT+Z0B2rRqwtIGM6uo7tUF67m4tB+pbJAHvQUFMmEmFm9YtF
	 AgKF+tqmluBtflQK10FrA5zOORROvDqjFKMH4PA81EFb7kBj5K6OSaz76hzar8fg1VdKK
	 eD2u332l4HEU7rHQRYkoR7D2J6MHLvvtKczVa6P9ndO5/+83IM+jnYbtk+S+Bzw8X0K2F
	 ty89nV2H512Aq5ujyfXITycwfYgpsIwINtGiPkfm3I9yavCBunytfOXHEI8tcon4PuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3T06gW0t5fzQs9lmIfGZ/I301/IZwcy9qlB7r8uatls=;
	b=Bk8d/Lr73Dj5Vmx/EQwD0mhpCKidOFJ4nyXI6mGexS74wcUYb4nGQPVt1jeOOmX+a3fr
	 eqGPMSJwmDYCM3RJNxeQUuHe88SzsDRVNqp5KeiTuZEjB4yQlSjot6ScjTyINv3iIkJIr
	 vnD1cfGoy+PIKE/rNgvalrRdI8mc3vDwdaab8OCpiLQtKSfBJ5QRR1OUdotCDKZneix0P
	 OfCe0Erca2pGOxwmFAE1Qmba4fHEJPC+P1aNX6YfHiWBN0IhT8ZjNQA5xM2Le3LxEfTnI
	 rRW9ND3Z9DjWG+5znvwnp8VIv0XglSrpaLX7RktpvsJnlyVy5stTsOiLGiwVa1g/v4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzEUfZTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA28606A32E
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 14:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzEUfZTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F7C1F000DE;
	Fri, 18 Dec 2026 14:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605193;
	bh=3T06gW0t5fzQs9lmIfGZ/I301/IZwcy9qlB7r8uatls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OzEUfZTsvgmtNGcib3PSGUpOFdXaYlPXxxiKfszNiAkQTJwgAgdRGEwQF4f53Lyhr
	 IAsImul+IWBYE8dPKsnwPNtJ63yQRgae38y+pL3tMSI47eEwIO6qf7Yo9eSPAcUstZ
	 KWxGhA3M5uTnsC8ZBSRvZcfHanYI0dt7kj5oDa7tpVuXIbHyI1+5CEkKf/OpYX1Qg2
	 izfD/1jL9cIX9tJGlGwxJlficPd6tu2jtzRlt3T22Y2MFy7n+eMMisv3sTtOAjHRwr
	 Wh3Ps9URPGn4vutxeluSNjW4tE37CH6y2owcL9CoaQGLyUdc060ODCWZjdWa2XHXzL
	 krjrclfFnC2Ig==
Message-ID: <sashiko-outbox-277958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/intel: Fix hang when removing a controller
 disabled by vga_switcheroo
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateus Seiboth" <mateusseiboth@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218142822.1919203-1-mateusseiboth@gmail.com>
References: <20261218142822.1919203-1-mateusseiboth@gmail.com>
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
Date: Fri, 18 Dec 2026 14:46:32 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: hda/intel: azx_remove() exposes D3cold controller and
  MMIO teardown
- [Medium] ALSA: hda/intel: azx_remove() can double-disconnect card via
  unlock
- [Medium] ALSA: hda/intel: azx_remove() leaks pm_runtime disable_depth
  on pci->dev
- [Medium] ALSA: hda/intel: azx_remove() unlock races with
  vga_switcheroo callbacks
- [Medium] ALSA: hda/intel: TOCTOU unlock window before snd_card_free()
  in azx_remove()
- [Low] ALSA: hda/intel: missing Fixes trailer for commit a82d51ed24bb
- [Low] ALSA: hda/intel: duplicate snd_hda_unlock_devices() left in
  azx_free()
--

commit c0c4e534228abb03851e65a9e3d45e1b60c18bb5
Author: Mateus Seiboth <mateusseiboth@gmail.com>

> ALSA: hda/intel: Fix hang when removing a controller disabled by vga_swit=
cheroo
>
> On a MacBook Pro (15", late 2013) whose discrete NVIDIA GPU and its
> HDMI audio controller were powered off through vga_switcheroo, unbinding
> snd_hda_intel from that controller never returns: the unbind task
> sleeps forever in snd_card_free(), holding the device lock, and the
> machine can no longer power off.
>
> When vga_switcheroo turns the controller off, azx_vs_set_state() locks
> the card with snd_hda_lock_devices(), which sets card->shutdown. On
> removal, azx_remove() calls snd_card_free(), and snd_card_disconnect()
> returns early for a card whose shutdown flag is already set. The card
> device is then never deleted, its last reference is never dropped, and
> snd_card_free() waits for a release completion that never comes.
>
> Drop the vga_switcheroo lock with snd_hda_unlock_devices() before
> freeing the card of a controller that vga_switcheroo disabled, as
> azx_vs_set_state() does when the GPU is switched on again.
>
> Cc: stable@vger.kernel.org
> Reported-by: b1t0y <49603418+b1t0y@users.noreply.github.com>
> Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/277
> Tested-by: b1t0y <49603418+b1t0y@users.noreply.github.com>
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>

[Severity: Low]
This looks like a bug fix for vga_switcheroo support, which placed
snd_hda_unlock_devices() in azx_free() instead of before snd_card_free().
Should this include:

  Fixes: a82d51ed24bb ("ALSA: hda - Support VGA-switcheroo")

> diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
> index 1f754f04eea8d..25e6bb82427ba 100644
> --- a/sound/hda/controllers/intel.c
> +++ b/sound/hda/controllers/intel.c
> @@ -2485,6 +2485,15 @@ static void azx_remove(struct pci_dev *pci)
> =20
>  		clear_bit(chip->dev_index, probed_devs);
>  		pci_set_drvdata(pci, NULL);
> +		/* vga_switcheroo disabled this controller with the pseudo
> +		 * device lock (card->shutdown =3D 1). snd_card_disconnect()
> +		 * returns early on a card that is already shut down, never
> +		 * drops the reference of device_add() and snd_card_free()
> +		 * waits for it forever. Unlock before freeing the card.
> +		 */
> +		if (use_vga_switcheroo(hda) && chip->disabled &&
> +		    hda->probe_continued)
> +			snd_hda_unlock_devices(&chip->bus);
>  		snd_card_free(card);
>  	}
>  }

[Severity: Medium]
Can clearing card->shutdown here expose a powered-off controller to
userspace opens and MMIO teardown?

Because ALSA minors remain registered until snd_card_disconnect() runs,
a concurrent open() can pass snd_card_file_add_data(), pin card->card_dev
to stall snd_card_free(), and enter azx_pcm_open().  azx_pcm_open()
ignores the -EACCES from snd_hda_power_up() when runtime PM is disabled
and runs hinfo->ops.open() against a controller in PCI_D3cold.

In addition, now that azx_free() is reached with chip->disabled true,
its MMIO teardown (azx_clear_irq_pending(), azx_stop_all_streams(),
azx_stop_chip()) is gated only on bus->chip_init without checking
!chip->disabled.  If pm_runtime_suspend(card->dev) in azx_vs_set_state()
failed to suspend the controller, bus->chip_init stays true and azx_free()
reads and writes registers on a powered-off PCI_D3cold device.

[Severity: Medium]
Can azx_remove() trigger a second snd_card_disconnect() if the card was
already disconnected?

If disable_msi_reset_irq() calls azx_acquire_irq(chip, 1) and
request_irq() fails, it calls snd_card_disconnect(chip->card) while
leaving hda->init_failed cleared.  A later azx_vs_set_state() OFF sets
chip->disabled =3D true even though snd_hda_lock_devices() fails with
-EINVAL because card->shutdown is already set.

On removal, snd_hda_unlock_devices() then clears card->shutdown and
snd_card_free() runs snd_card_disconnect() a second time.  That clears
snd_cards[card->number] (clobbering any card that reused the slot) and
overwrites mfile->disconnected_f_op with &snd_shutdown_f_ops on open
files, causing snd_disconnect_release() to recurse and panic() on close.

[Severity: Medium]
Does this path leak pci->dev.power.disable_depth when removing a disabled
controller?

azx_vs_set_state() calls pm_runtime_disable(card->dev) when turning the
controller off, which is normally balanced by pm_runtime_enable(card->dev)
when turning it back on.  azx_remove() now lets teardown complete without
calling pm_runtime_enable(card->dev), azx_free() has a net-zero
disable/enable pair, and pci_device_remove() never re-enables runtime PM.

Because &pci->dev outlives driver unbind, disable_depth remains stuck
above zero across a rebind, permanently preventing runtime suspend of
the HDA controller and its paired discrete GPU.

[Severity: Medium]
Can the chip->disabled check and unlock here race with vga_switcheroo
callbacks?

vga_switcheroo_unregister_client() is still deferred to azx_free(), and
azx_remove() does not synchronize against vgasr_mutex:

CPU0                              CPU1
azx_remove()                      azx_vs_set_state(..., OFF)
                                    card =3D pci_get_drvdata(pci)
  pci_set_drvdata(pci, NULL)
  if (... && chip->disabled ...)
    /* false, skips unlock */
                                    chip->disabled =3D true
                                    snd_hda_lock_devices(&chip->bus)
                                      /* sets card->shutdown =3D 1 */
  snd_card_free(card)
    snd_card_disconnect(card)
      /* sees shutdown, returns */
    wait_for_completion(...)  <-- hangs forever

A concurrent azx_vs_can_switch() can similarly lock card->shutdown while
chip->disabled is false and hang snd_card_free(), or azx_vs_set_state()
ON can clear card->shutdown and resume codecs mid-teardown.  Unregistering
the vga_switcheroo client in azx_remove() before clearing drvdata and
checking chip->disabled would serialize against these callbacks.

[Severity: Medium]
Is there a TOCTOU window between snd_hda_unlock_devices() and
snd_card_disconnect()?

snd_hda_unlock_devices() clears card->shutdown and releases
card->files_lock before snd_card_free() -> snd_card_disconnect()
re-acquires it:

CPU0                              CPU1
azx_remove()                      snd_hda_codec_reset()
  snd_hda_unlock_devices(...)
    /* card->shutdown =3D 0,
     * drops files_lock */
                                    snd_hda_lock_devices(bus)
                                      /* sets card->shutdown =3D 1 */
  snd_card_free(card)
    snd_card_disconnect(card)
      /* sees shutdown, returns */
    wait_for_completion(...)  <-- hangs forever

A concurrent sysfs codec reset via clear or reconfig can re-lock
card->shutdown in that window and re-introduce the permanent hang in
snd_card_free().  A concurrent open() racing into the same window can
also pin card->card_dev while pci_get_drvdata(pci) is already NULL.

[Severity: Low]
Should the existing snd_hda_unlock_devices() call in azx_free() be
removed?

azx_remove() leaves chip->disabled and hda->probe_continued set, so
during snd_card_do_free() -> snd_device_free_all(), azx_dev_free() ->
azx_free() (SNDRV_DEV_LOWLEVEL) runs before snd_ctl_dev_free()
(SNDRV_DEV_CONTROL) and resets card->shutdown from 1 back to 0.
snd_ctl_dev_free() -> __snd_ctl_remove() -> snd_ctl_notify() then
bypasses its card->shutdown early return for every kcontrol on the card.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142822.1919=
203-1-mateusseiboth@gmail.com?part=3D1
