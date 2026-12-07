Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671249;
	b=v6x4MOybuOOm/pyv/1RpZv3pZKzAQ75JvRe4nBUvUvfrNPC5EGJP/9Fbqn7rGwq3+3Ct
	 cUe+RHiBcP6DcXmiWBA3YXGrdg0OYz4YsIRFEL/BuUg6enJzixBtzDElh4yUimJQqsbe4
	 OoWGP3Ahv6ubGCpDjuDrHnZouQbMn0Cix3+CLjOjE4aPzSwzhfU5WIuZ1zfEdvVSlWl3U
	 ACJJzweVhaC8W5ba3AoFuc4xd1ncu6g5VrGd3wZrmCTKnqkjwCXK5eOiL1VF0j11p/ccu
	 FF+8gqQ9hIi3YHrigdP/71jV71rkeWXCBociO0AMHZIvkov3/c3v1eL198KEPAfB3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671249;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1fPJLR4Xjcvy9PBQ3OZQwuLZR3T9w7lbpEp1e6LyUAM=;
	b=L8/WmHgohRHQNcRdFwgSuXUlmCq7vXfxYARTTfWlTzLMxSNJj2vmDwc+yyBN+RrsATeV
	 6w4q2lZP/l0aPgIDdXrepWY71yaobF/I89NnZ26PSiLObmxLtee8AFbWD9DwPMvdpbbO9
	 JdAy+FqlS+rbIw0Q1YSf/rPfYIGNJuAld8bmRtqm79xz4q24s+6Gc6cWlA6S8fvkGvnsb
	 6haGdQViXE/kw0tYnl9/+Bj2IGe/Ve2OUb1xFj5YsRNkq6VMHmmEewPfUaFMwDAiIbMl3
	 bU3Wx/WA/CfsU4nT5b3JYgCWnLx7Roko0Vkkh5K12VhoFxDz9hndOX3IpvZa05kjhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uOvhlAbS;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F777606A32D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F777606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uOvhlAbS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796671244; x=1796930444;
	bh=1fPJLR4Xjcvy9PBQ3OZQwuLZR3T9w7lbpEp1e6LyUAM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=uOvhlAbSnJpGppNLEMF7KSYTkPz/iMgPo6EYM3PZcp7xqaWufHVdTD0VZhoWWQo7U
	 N2AU/t4Q9ESob27lMKFqgM3xwa9tbP3AD3w72W/3eDmkZOyCzgvx2sm25VgLisb4L4
	 rIF5+P+fGJQi1eZUJ9PdIuWVh9bxKrJ89edkBK6Af8aVu5Ja4LkkAPtO9LdjuUbIcf
	 HtN1JooOVOpiVCMit4U/SRFGeDgd+zkLJ9V4BkHUpzpEm6SS7+6/qnCadrQcUAGpgV
	 Csj+p5ft4ru8G3diWqV1Y/629OmjKBWrQemubaMqDS5ks9zkesxRcipSAiJEAx6gEQ
	 MRKCSmD/K+Jbg==
Date: Mon, 07 Dec 2026 19:20:39 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: charlysound <charlysound@proton.me>
Cc: "tiwai@suse.com" <tiwai@suse.com>, "perex@perex.cz" <perex@perex.cz>
Subject: [RFC] ALSA: PCM frontend for a userspace RME USB audio engine
Message-ID: <Tb_4JLM0Sguta948mrmMkc--agePi9E9IFg6Fjadg_u-B8KW0iQsJJWoBsDgMPu43Ays2WUWEciHXA7G0OP8q93Na-fyfVeZ5WPpTz5yIek=@proton.me>
Feedback-ID: 240142600:user:proton
X-Pm-Message-ID: ca82c420165a86dd728a81ddb1cf0fbdddcdd349
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Takashi, Jaroslav, and ALSA developers,

I work on UFX+ Linux, an independent project with a userspace audio and
control engine for the native USB mode of RME interfaces. I'd like your
advice on whether the ALSA PCM frontend we ship as snd-rme-pcm is a
reasonable candidate for the kernel, and what interface you would
prefer for this use case.

The Fireface UFX+ presents a concrete case. At 48 kHz in native USB 3
mode it has 94 capture channels and 94 playback channels. Applications
which enumerate and open ALSA hw: devices can use the card directly.
Userspace continues to handle the native USB transport, hardware
clocking, and device control. Distribution kernels could ship an
in-tree frontend and spare direct ALSA users a local DKMS build.

The prototype registers a duplex ALSA card for each open /dev/rme-pcm
owner that completes setup. Setup declares the current session's rate,
independent capture and playback channel counts, and identity. The
producer supplies capture frames and retrieves playback frames as the
USB session runs. Its transfers advance the PCM positions. Closing the
producer disconnects the corresponding ALSA card. The kernel module
contains the PCM frontend and leaves USB ownership to userspace.

We also have a libasound PCM plugin for clients that can select it by
name. The direct ALSA use case requires a card enumerated by the kernel.
We considered snd-aloop as well. A wider loopback would address the
channel count, and we'd still need to account for how the stream
positions and card lifetime follow the userspace producer.

Would ALSA consider an in-tree frontend for this architecture? In
particular, would you prefer adapting an existing mechanism, or would
you consider an interface that lets a userspace producer register and
pace a multichannel PCM? Feedback on the userspace ABI, access model,
and what a hardware-independent test should demonstrate would help
shape a follow-up.

For context, this snapshot is the GPL-2.0 module shipped in the public
UFX+ Linux Mint/Fedora release linked below. The DKMS package was tested
in Mint 22 and Fedora 44 guests. The source can be reproduced without
installing the suite by extracting the Mint archive and using dpkg-deb
-x on its rme-native-host package. The module sources are under
usr/src/rme-pcm-0.1.0 in the extracted package.

https://github.com/charlysound/UFXPlus-Linux/releases/tag/v0.1.0-alpha.8%2B=
release.2

Thanks,
Adrien
UFX+ Linux (charlysound)

---
Current out-of-tree snapshot for review

--- Makefile ---

obj-m +=3D snd-rme-pcm.o
snd-rme-pcm-y :=3D rme_pcm.o
KDIR ?=3D /lib/modules/$(shell uname -r)/build
all:
=09$(MAKE) -C $(KDIR) M=3D$(CURDIR) modules
clean:
=09$(MAKE) -C $(KDIR) M=3D$(CURDIR) clean

--- rme_pcm_uapi.h ---

/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
#ifndef RME_PCM_UAPI_H
#define RME_PCM_UAPI_H
#include <linux/types.h>
#include <linux/ioctl.h>

#define RME_PCM_ABI_VERSION 1
#define RME_PCM_MAX_CHANNELS 256
#define RME_PCM_UID_SIZE 1024
/* Each open owns one immutable device/format generation. SETUP returns the
 * allocated ALSA index and ID; no USB discovery or control occurs here. */
struct rme_pcm_setup_v1 {
    __u32 abi_version, flags, rate, capture_channels, playback_channels, re=
served0;
    __aligned_u64 generation;
    __s32 card_index;
    __u32 reserved1[3];
    char uid[RME_PCM_UID_SIZE];
    char card_id[16];
    char card_name[80];
};
/* Samples are interleaved, full-scale signed S32, in physical channel orde=
r. */
struct rme_pcm_transfer_v1 {
    __u32 abi_version, frames, channels, reserved;
    __aligned_u64 generation, samples;
};
#define RME_PCM_SETUP _IOWR('R', 0x70, struct rme_pcm_setup_v1)
#define RME_PCM_PLAY _IOWR('R', 0x71, struct rme_pcm_transfer_v1)
#define RME_PCM_CAPTURE _IOW('R', 0x72, struct rme_pcm_transfer_v1)
#endif

--- rme_pcm.c ---

// SPDX-License-Identifier: GPL-2.0
/* Common ALSA frontend for RME userspace USB engines. The USB completion
 * owner advances PCM positions; there is no software audio clock here.
 * Adapted from the existing UFX+ frontend, retaining its sample/ring rules=
.
 * Independent open files own independent cards and immutable generations.
 */
#include <linux/module.h>
#include <linux/device.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/compat.h>
#include <linux/mutex.h>
#include <linux/list.h>
#include <linux/slab.h>
#include <linux/uaccess.h>
#include <linux/vmalloc.h>
#if __has_include(<linux/unaligned.h>)
#include <linux/unaligned.h>
#else
#include <asm/unaligned.h>
#endif
#include <sound/core.h>
#include <sound/pcm.h>
#include <sound/pcm_params.h>
#include "rme_pcm_uapi.h"
#define MAX_FRAMES 32768
#define MAX_TRANSFER_FRAMES 4096
struct direction {
    struct mutex mutex;
    spinlock_t lock;
    struct snd_pcm_substream *substream;
    void *area;
    s32 *scratch;
    u64 frames, generation;
    bool running;
};
struct rme_chip {
    struct snd_card *card;
    struct snd_pcm *pcm;
    struct mutex configuration;
    struct direction dir[2];
    struct list_head entry;
    struct rme_pcm_setup_v1 setup;
    bool active;
    u32 rate, channels[2];
    u64 generation;
};
struct bridge_file { struct mutex mutex; struct rme_chip *chip; };
static DEFINE_MUTEX(cards_mutex);
static LIST_HEAD(cards);
static struct device *parent;
static const struct snd_pcm_hardware hardware =3D {
    .info =3D SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP |
            SNDRV_PCM_INFO_MMAP_VALID | SNDRV_PCM_INFO_BLOCK_TRANSFER | SND=
RV_PCM_INFO_BATCH,
    .formats =3D SNDRV_PCM_FMTBIT_S32_LE | SNDRV_PCM_FMTBIT_S16_LE |
               SNDRV_PCM_FMTBIT_S24_LE | SNDRV_PCM_FMTBIT_S24_3LE,
    .rates =3D SNDRV_PCM_RATE_CONTINUOUS,
    .rate_min =3D 32000, .rate_max =3D 192000,
    .channels_min =3D 1, .channels_max =3D RME_PCM_MAX_CHANNELS,
    .buffer_bytes_max =3D MAX_FRAMES * RME_PCM_MAX_CHANNELS * 4,
    .period_bytes_min =3D 32 * 2, .period_bytes_max =3D 8192 * RME_PCM_MAX_=
CHANNELS * 4,
    .periods_min =3D 2, .periods_max =3D 1024,
};
static int pcm_open(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    int ret =3D 0;
    mutex_lock(&chip->configuration);
    if (!chip->active) { ret =3D -ENODEV; goto out; }
    s->runtime->hw =3D hardware;
    s->runtime->hw.channels_min =3D s->runtime->hw.channels_max =3D chip->c=
hannels[s->stream];
    s->runtime->hw.period_bytes_min =3D 32 * chip->channels[s->stream] * 2;
    s->runtime->hw.period_bytes_max =3D 8192 * chip->channels[s->stream] * =
4;
    s->runtime->hw.buffer_bytes_max =3D MAX_FRAMES * chip->channels[s->stre=
am] * 4;
    ret =3D snd_pcm_hw_constraint_single(s->runtime, SNDRV_PCM_HW_PARAM_RAT=
E, chip->rate);
    if (ret < 0) goto out;
    ret =3D snd_pcm_hw_constraint_integer(s->runtime, SNDRV_PCM_HW_PARAM_PE=
RIODS);
    if (ret < 0) goto out;
    ret =3D snd_pcm_hw_constraint_minmax(s->runtime, SNDRV_PCM_HW_PARAM_PER=
IOD_SIZE, 32, 8192);
    if (ret < 0) goto out;
    ret =3D snd_pcm_hw_constraint_minmax(s->runtime, SNDRV_PCM_HW_PARAM_BUF=
FER_SIZE, 64, MAX_FRAMES);
    if (ret < 0) goto out;
    mutex_lock(&d->mutex);
    d->substream =3D s;
    mutex_unlock(&d->mutex);
    ret =3D 0;
 out:
    mutex_unlock(&chip->configuration);
    return ret;
}
static int pcm_close(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    unsigned long flags;
    mutex_lock(&chip->configuration);
    mutex_lock(&d->mutex);
    spin_lock_irqsave(&d->lock, flags);
    d->running =3D false; d->generation++;
    spin_unlock_irqrestore(&d->lock, flags);
    d->substream =3D NULL;
    mutex_unlock(&d->mutex);
    mutex_unlock(&chip->configuration);
    return 0;
}
static int pcm_params(struct snd_pcm_substream *s, struct snd_pcm_hw_params=
 *p)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    if (!READ_ONCE(chip->active) || params_channels(p) !=3D READ_ONCE(chip-=
>channels[s->stream]) ||
        params_rate(p) !=3D READ_ONCE(chip->rate) || params_buffer_bytes(p)=
 > MAX_FRAMES * chip->channels[s->stream] * 4)
        return -EINVAL;
    mutex_lock(&d->mutex);
    s->runtime->dma_area =3D d->area;
    s->runtime->dma_bytes =3D params_buffer_bytes(p);
    memset(d->area, 0, PAGE_ALIGN(s->runtime->dma_bytes));
    mutex_unlock(&d->mutex);
    return 0;
}
static int pcm_free(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    mutex_lock(&d->mutex);
    s->runtime->dma_area =3D NULL; s->runtime->dma_bytes =3D 0;
    mutex_unlock(&d->mutex);
    return 0;
}
static int pcm_prepare(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    unsigned long flags;
    if (!READ_ONCE(chip->active)) return -ENODEV;
    mutex_lock(&d->mutex);
    spin_lock_irqsave(&d->lock, flags);
    d->frames =3D 0; d->running =3D false; d->generation++;
    spin_unlock_irqrestore(&d->lock, flags);
    mutex_unlock(&d->mutex);
    return 0;
}
static int pcm_trigger(struct snd_pcm_substream *s, int cmd)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    unsigned long flags;
    bool running;
    switch (cmd) {
    case SNDRV_PCM_TRIGGER_START: running =3D true; break;
    case SNDRV_PCM_TRIGGER_STOP: running =3D false; break;
    default: return -EINVAL;
    }
    if (running && !READ_ONCE(chip->active)) return -ENODEV;
    spin_lock_irqsave(&d->lock, flags);
    d->running =3D running; d->generation++;
    spin_unlock_irqrestore(&d->lock, flags);
    return 0;
}
static snd_pcm_uframes_t pcm_pointer(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    unsigned long flags; u64 frames;
    spin_lock_irqsave(&d->lock, flags); frames =3D d->frames; spin_unlock_i=
rqrestore(&d->lock, flags);
    return s->runtime->buffer_size ? frames % s->runtime->buffer_size : 0;
}
static int pcm_mmap(struct snd_pcm_substream *s, struct vm_area_struct *vma=
)
{
    if (!s->runtime->dma_area) return -ENODEV;
    if (vma->vm_pgoff || vma->vm_end - vma->vm_start > PAGE_ALIGN(s->runtim=
e->dma_bytes))
        return -EINVAL;
    vm_flags_set(vma, VM_DONTEXPAND | VM_DONTDUMP);
    return remap_vmalloc_range(vma, s->runtime->dma_area, 0);
}
static struct page *pcm_page(struct snd_pcm_substream *s, unsigned long off=
set)
{
    return vmalloc_to_page(s->runtime->dma_area + offset);
}
static int pcm_sync_stop(struct snd_pcm_substream *s)
{
    struct rme_chip *chip =3D snd_pcm_substream_chip(s);
    struct direction *d =3D &chip->dir[s->stream];
    mutex_lock(&d->mutex);
    mutex_unlock(&d->mutex);
    return 0;
}
static const struct snd_pcm_ops pcm_ops =3D {
    .open =3D pcm_open, .close =3D pcm_close, .ioctl =3D snd_pcm_lib_ioctl,
    .hw_params =3D pcm_params, .hw_free =3D pcm_free, .prepare =3D pcm_prep=
are,
    .trigger =3D pcm_trigger, .pointer =3D pcm_pointer, .sync_stop =3D pcm_=
sync_stop,
    .page =3D pcm_page, .mmap =3D pcm_mmap,
};
static long transfer(struct rme_chip *chip, unsigned long arg, int directio=
n)
{
    struct rme_pcm_transfer_v1 p;
    struct direction *d =3D &chip->dir[direction];
    struct snd_pcm_substream *s;
    struct snd_pcm_runtime *r;
    unsigned long flags;
    u64 frames, available, appl, boundary;
    u64 generation;
    size_t bytes, offset, first;
    bool running, elapsed =3D false, drain_end =3D false;
    int ret =3D 0;
    void __user *user;
    if (copy_from_user(&p, (void __user *)arg, sizeof(p))) return -EFAULT;
    if (!p.frames || p.frames > 4096 || p.channels !=3D READ_ONCE(chip->cha=
nnels[direction]) ||
        p.abi_version !=3D RME_PCM_ABI_VERSION || p.reserved) return -EINVA=
L;
    if (!READ_ONCE(chip->active)) return -ENODEV;
    if (p.generation !=3D chip->generation) return -ESTALE;
    bytes =3D (size_t)p.frames * p.channels * 4;
    user =3D u64_to_user_ptr(p.samples);
    mutex_lock(&d->mutex);
    s =3D d->substream;
    if (!s || !s->runtime || !s->runtime->dma_area) goto inactive;
    r =3D s->runtime;
    spin_lock_irqsave(&d->lock, flags);
    running =3D d->running; frames =3D d->frames; generation =3D d->generat=
ion;
    spin_unlock_irqrestore(&d->lock, flags);
    /* hw_params publishes our dma_area before ALSA finishes runtime geomet=
ry.
     * A USB completion while the application is still configuring the PCM =
is
     * inactive, not a fatal channel mismatch. START is the geometry bounda=
ry.
     * Keep real active-stream geometry and owner checks strict. */
    if (!running) goto inactive;
    if (p.channels !=3D r->channels || !READ_ONCE(chip->active)) {
        ret =3D -EINVAL; goto out;
    }
    boundary =3D r->boundary;
    if (!boundary || !r->buffer_size || !r->period_size) { ret =3D -EINVAL;=
 goto out; }
    appl =3D READ_ONCE(r->control->appl_ptr);
    if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
        available =3D (appl + boundary - frames % boundary) % boundary;
    else available =3D r->buffer_size - min_t(u64, r->buffer_size,
                                 (frames % boundary + boundary - appl) % bo=
undary);
    drain_end =3D direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK &&
        r->status->state =3D=3D SNDRV_PCM_STATE_DRAINING && available <=3D =
p.frames;
    if (p.frames > available) {
        /* ALSA draining may finish on a partial USB batch. */
        if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK && r->status->state =
=3D=3D SNDRV_PCM_STATE_DRAINING) {
            p.frames =3D min_t(u64, available, p.frames);
            if (clear_user(user, bytes)) { ret =3D -EFAULT; goto out; }
            bytes =3D (size_t)p.frames * p.channels * 4;
        } else {
            snd_pcm_stop_xrun(s); ret =3D -EPIPE; goto out;
        }
    }
    if (r->format !=3D SNDRV_PCM_FORMAT_S32_LE) {
        unsigned int f, ch, width =3D snd_pcm_format_physical_width(r->form=
at) / 8;
        if (direction =3D=3D SNDRV_PCM_STREAM_CAPTURE && copy_from_user(d->=
scratch, user, bytes)) {
            ret =3D -EFAULT; goto out;
        }
        for (f =3D 0; f < p.frames; f++) for (ch =3D 0; ch < p.channels; ch=
++) {
            u8 *sample =3D d->area + (((frames + f) % r->buffer_size) * p.c=
hannels + ch) * width;
            size_t i =3D (size_t)f * p.channels + ch;
            if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
                u32 value =3D width =3D=3D 2 ? get_unaligned_le16(sample) :=
 width =3D=3D 3 ?
                    sample[0] | (u32)sample[1] << 8 | (u32)sample[2] << 16 =
: get_unaligned_le32(sample);
                d->scratch[i] =3D value << (r->format =3D=3D SNDRV_PCM_FORM=
AT_S16_LE ? 16 : 8);
            } else {
                u32 value =3D d->scratch[i] >> (r->format =3D=3D SNDRV_PCM_=
FORMAT_S16_LE ? 16 : 8);
                if (width =3D=3D 2) put_unaligned_le16(value, sample);
                else if (width =3D=3D 4) put_unaligned_le32(value, sample);
                else { sample[0] =3D value; sample[1] =3D value >> 8; sampl=
e[2] =3D value >> 16; }
            }
        }
        if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK && copy_to_user(user=
, d->scratch, bytes)) {
            ret =3D -EFAULT; goto out;
        }
        goto advanced;
    }
    offset =3D (frames % r->buffer_size) * p.channels * 4;
    first =3D min_t(size_t, bytes, r->dma_bytes - offset);
    if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
        if (copy_to_user(user, d->area + offset, first) ||
            copy_to_user((char __user *)user + first, d->area, bytes - firs=
t)) ret =3D -EFAULT;
    } else if (copy_from_user(d->area + offset, user, first) ||
               copy_from_user(d->area, (char __user *)user + first, bytes -=
 first)) ret =3D -EFAULT;
    if (ret) goto out;
 advanced:
    spin_lock_irqsave(&d->lock, flags);
    if (d->generation =3D=3D generation && d->running) {
        d->frames +=3D p.frames;
        elapsed =3D drain_end || frames / r->period_size !=3D d->frames / r=
->period_size;
    }
    spin_unlock_irqrestore(&d->lock, flags);
    goto out;
 inactive:
    if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK && clear_user(user, byte=
s)) ret =3D -EFAULT;
 out:
    if (elapsed) snd_pcm_period_elapsed(s);
    mutex_unlock(&d->mutex);
    return ret;
}
/* ALSA holds the card until all PCM files (including mmap-held files) clos=
e.
 * In particular, owner disconnect never frees memory still mapped by a cli=
ent. */
static void card_private_free(struct snd_card *card)
{
    struct rme_chip *chip =3D card->private_data;
    int i;
    for (i =3D 0; i < 2; i++) {
        vfree(chip->dir[i].area);
        vfree(chip->dir[i].scratch);
    }
}
static void disconnect_card(struct rme_chip *chip)
{
    int i;
    mutex_lock(&cards_mutex);
    list_del_init(&chip->entry);
    mutex_unlock(&cards_mutex);
    mutex_lock(&chip->configuration);
    WRITE_ONCE(chip->active, false);
    for (i =3D 0; i < 2; i++) {
        struct direction *d =3D &chip->dir[i];
        mutex_lock(&d->mutex);
        if (d->substream) snd_pcm_stop_xrun(d->substream);
        mutex_unlock(&d->mutex);
    }
    mutex_unlock(&chip->configuration);
    snd_card_disconnect(chip->card);
    snd_card_free_when_closed(chip->card);
    /* chip may have been freed: do not access it after this point. */
}
static bool valid_rate(u32 rate)
{
    switch (rate) {
    case 32000: case 44100: case 48000: case 64000: case 88200:
    case 96000: case 128000: case 176400: case 192000: return true;
    default: return false;
    }
}
static bool terminated(const char *s, size_t n)
{
    return s[0] && memchr(s, 0, n);
}
static long setup(struct bridge_file *owner, unsigned long arg, struct rme_=
pcm_setup_v1 *p)
{
    struct snd_card *card;
    struct rme_chip *chip, *other;
    unsigned int i;
    int ret;
    if (p->abi_version !=3D RME_PCM_ABI_VERSION || p->flags || p->reserved0=
 ||
        p->reserved1[0] || p->reserved1[1] || p->reserved1[2] ||
        !p->generation || !valid_rate(p->rate) ||
        !p->capture_channels || p->capture_channels > RME_PCM_MAX_CHANNELS =
||
        !p->playback_channels || p->playback_channels > RME_PCM_MAX_CHANNEL=
S ||
        !terminated(p->uid, sizeof(p->uid)) ||
        !terminated(p->card_id, sizeof(p->card_id)) ||
        !terminated(p->card_name, sizeof(p->card_name))) return -EINVAL;
    for (i =3D 0; p->card_id[i]; i++)
        if (!((p->card_id[i] >=3D 'A' && p->card_id[i] <=3D 'Z') ||
              (p->card_id[i] >=3D 'a' && p->card_id[i] <=3D 'z') ||
              (p->card_id[i] >=3D '0' && p->card_id[i] <=3D '9'))) return -=
EINVAL;
    if (owner->chip) {
        chip =3D owner->chip;
        if (strcmp(chip->setup.uid, p->uid) || p->generation !=3D chip->gen=
eration ||
            p->rate !=3D chip->rate || p->capture_channels !=3D chip->chann=
els[1] ||
            p->playback_channels !=3D chip->channels[0] ||
            strcmp(chip->setup.card_id, p->card_id) ||
            strcmp(chip->setup.card_name, p->card_name)) return -EBUSY;
        return copy_to_user((void __user *)arg, &chip->setup, sizeof(*p)) ?=
 -EFAULT : 0;
    }
    if (p->card_index !=3D -1) return -EINVAL;
    mutex_lock(&cards_mutex);
    list_for_each_entry(other, &cards, entry) {
        if (!strcmp(other->setup.uid, p->uid)) { ret =3D -EBUSY; goto unloc=
k; }
    }
    ret =3D snd_card_new(parent, -1, p->card_id, THIS_MODULE, sizeof(*chip)=
, &card);
    if (ret) goto unlock;
    chip =3D card->private_data;
    chip->card =3D card;
    card->private_free =3D card_private_free;
    mutex_init(&chip->configuration);
    INIT_LIST_HEAD(&chip->entry);
    chip->setup =3D *p;
    chip->rate =3D p->rate;
    chip->generation =3D p->generation;
    chip->channels[0] =3D p->playback_channels;
    chip->channels[1] =3D p->capture_channels;
    for (i =3D 0; i < 2; i++) {
        struct direction *d =3D &chip->dir[i];
        mutex_init(&d->mutex);
        spin_lock_init(&d->lock);
        d->area =3D vmalloc_user((size_t)MAX_FRAMES * chip->channels[i] * 4=
);
        d->scratch =3D vzalloc((size_t)MAX_TRANSFER_FRAMES * chip->channels=
[i] * 4);
        if (!d->area || !d->scratch) { ret =3D -ENOMEM; goto free; }
    }
    strscpy(card->driver, "RMEPCM", sizeof(card->driver));
    strscpy(card->shortname, p->card_name, sizeof(card->shortname));
    snprintf(card->longname, sizeof(card->longname), "%.46s / native RME us=
erspace transport", p->card_name);
    ret =3D snd_pcm_new(card, "RME PCM", 0, 1, 1, &chip->pcm);
    if (ret) goto free;
    chip->pcm->private_data =3D chip;
    strscpy(chip->pcm->name, p->card_name, sizeof(chip->pcm->name));
    snd_pcm_set_ops(chip->pcm, SNDRV_PCM_STREAM_PLAYBACK, &pcm_ops);
    snd_pcm_set_ops(chip->pcm, SNDRV_PCM_STREAM_CAPTURE, &pcm_ops);
    WRITE_ONCE(chip->active, true);
    ret =3D snd_card_register(card);
    if (ret) goto free;
    chip->setup.card_index =3D card->number;
    strscpy(chip->setup.card_id, card->id, sizeof(chip->setup.card_id));
    list_add_tail(&chip->entry, &cards);
    owner->chip =3D chip;
    mutex_unlock(&cards_mutex);
    if (copy_to_user((void __user *)arg, &chip->setup, sizeof(*p))) {
        owner->chip =3D NULL;
        disconnect_card(chip);
        return -EFAULT;
    }
    return 0;
 free:
    snd_card_free(card);
 unlock:
    mutex_unlock(&cards_mutex);
    return ret;
}
static int bridge_open(struct inode *inode, struct file *file)
{
    struct bridge_file *owner =3D kzalloc(sizeof(*owner), GFP_KERNEL);
    if (!owner) return -ENOMEM;
    mutex_init(&owner->mutex);
    file->private_data =3D owner;
    return 0;
}
static int bridge_release(struct inode *inode, struct file *file)
{
    struct bridge_file *owner =3D file->private_data;
    if (owner->chip) disconnect_card(owner->chip);
    kfree(owner);
    return 0;
}
static long bridge_ioctl(struct file *file, unsigned int cmd, unsigned long=
 arg)
{
    struct bridge_file *owner =3D file->private_data;
    long ret;
    struct rme_pcm_setup_v1 *p;
    mutex_lock(&owner->mutex);
    switch (cmd) {
    case RME_PCM_SETUP:
        p =3D memdup_user((void __user *)arg, sizeof(*p));
        if (IS_ERR(p)) ret =3D PTR_ERR(p);
        else { ret =3D setup(owner, arg, p); kfree(p); }
        break;
    case RME_PCM_PLAY: case RME_PCM_CAPTURE:
        ret =3D owner->chip ? transfer(owner->chip, arg,
              cmd =3D=3D RME_PCM_PLAY ? SNDRV_PCM_STREAM_PLAYBACK : SNDRV_P=
CM_STREAM_CAPTURE) : -ENODEV;
        break;
    default: ret =3D -ENOTTY;
    }
    mutex_unlock(&owner->mutex);
    return ret;
}
static loff_t bridge_no_llseek(struct file *file, loff_t offset, int whence=
)
{
    return -ESPIPE;
}
static const struct file_operations bridge_ops =3D {
    .owner =3D THIS_MODULE, .open =3D bridge_open, .release =3D bridge_rele=
ase,
    .unlocked_ioctl =3D bridge_ioctl,
#ifdef CONFIG_COMPAT
    .compat_ioctl =3D compat_ptr_ioctl,
#endif
    .llseek =3D bridge_no_llseek,
};
static struct miscdevice bridge =3D { .minor =3D MISC_DYNAMIC_MINOR, .name =
=3D "rme-pcm",
    .fops =3D &bridge_ops, .mode =3D 0600 };
static int __init rme_init(void)
{
    int ret;
    parent =3D root_device_register("rme-pcm");
    if (IS_ERR(parent)) return PTR_ERR(parent);
    ret =3D misc_register(&bridge);
    if (ret) root_device_unregister(parent);
    return ret;
}
static void __exit rme_exit(void)
{
    misc_deregister(&bridge);
    root_device_unregister(parent);
}
module_init(rme_init); module_exit(rme_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Common RME ALSA PCM frontend for userspace native USB t=
ransport");
MODULE_AUTHOR("RME Linux driver contributors");

