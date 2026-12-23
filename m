Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028157;
	b=YmD0YYprlSuIOlURtgejlXLJ3HLZs4m0B5CHjXQ1YrWo4BTdZ84SFJZ1Hwg//sr174mp
	 cvHVAlFQnY/dhgBDW+mb6gbLvQTdVCcFhfVPMB6RylXidPmNcg+S/44kEFgII8IcXqkVh
	 Y0IogGwZWW4rA0IBmLXEwnM1jvsJlxO5YVkFLgwsgK4PI8Yp2TEfG8yDu3PxXPKlHaQMg
	 GApqAmYw3ARduMgYr8y++heupBdMamO9fg3PlFpJ+BT5eG8O/0SAkL23nI3Xbwt38+Qwj
	 UzsM4Z5y7JE/p9C6lBELtWoqm1FNaX++SPPWk7QnR39Z7tnxd/R2J9hZp/FOiVTwxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028157;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type;
	bh=LFcAPn4ra6NsWVZSUzkdt9HbjFpaztdOw0Wb9MOAe4o=;
	b=aqe6MhdYK76wVn9fw9Wm0sI7J6/IdXnp0cWICjF61CL2xz2H8lFOYHdTwFKZsSQIJYg7
	 nCufL1c1aQA7bm7yuHvdJpRu+XE9AmzLXyAxLwII8QqUaWIKWqDcNJkTVFQkk0lgxB3BH
	 77fKeJY8hfLL7lgufc3CwDGO8yH7+rZQotkOPMZP7WNZjdgYJnttC3E5ugyUXeAlAcf/I
	 P6eDuBffVN9YUTisSqt8Moc1HabfEPsA5ZoRzOsdlGOhfCsdSkjoyWY91ESIUhrDEGRLT
	 6rzBFWg9OJqwQyHHls4Vo4/x4PQXV8WmfAVIfTxnPHUv45CirzGEwoPDyYVLiG+/bWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=iK3+hJeH;
	arc=none smtp.remote-ip=203.205.221.249
Received: from out203-205-221-249.mail.qq.com (out203-205-221-249.mail.qq.com [203.205.221.249])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA94606A31A;
	Wed, 23 Dec 2026 12:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=iK3+hJeH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798028145;
	bh=LFcAPn4ra6NsWVZSUzkdt9HbjFpaztdOw0Wb9MOAe4o=;
	h=From:To:Cc:Subject:Date;
	b=iK3+hJeH2C0nS3+IPA3UxtsE7HvJmlEhXuY+AtXn/ESlYWAbU6DLQL+grVkLcgAQo
	 AtzlBgEZyI1RIelkWg7J08yn+NYtwVZN5VXA1sDWjkvEfbc2mPzax+sJHlH+qMpUr7
	 ihy4lENOr8cib9kccxK4o+dk/GK7ne0F4axlMl3s=
Received: from [127.0.1.1] ([240e:604:761::646:697f])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3EAB82D9; Wed, 23 Dec 2026 20:15:42 +0800
X-QQ-mid: xmsmtpt1798028142tkv22ep2s
Message-ID: <tencent_751F019FAC9D28B51911574FB1D632210B0A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLqF2Wx+PCZIAqInuTHMazJY71k83JzF3aMq5oCDGGcQFs4ELorW
	 BEegrODg3ExHu3nlcQ97pzYPcUXwcftESs0lN8RpjFDBOmCipN3DGTW3h51kf4cs+BA8Z5T7Xoh8
	 /MmIse7IZaS5rPSgoQU9c6DixzzHGRHZo1OQ9JwQulR57CSmvjcno1zrv6sn492aRzMsdg4wicDd
	 SY/tUYc1zrUGmAXT17Xwvoe6UHx8c0nI/RThnL82C1lOyrilXDV2IkTnFSidACmSdvUKlz+2NnsM
	 24O/AnSNA6CKVHTBtvk0gGA3jw4RZ6E6cn5ZBmKoFCP49LvWBZNiJtKd5AXaVh0syraAzVSLm06/
	 iWV7aHbkq5X3ucfS+mS0RKc87tQvZ4oVYOXSBAQwl2+rCQnou01KLgdgx3Ns/vOcmrHaxe5MbzQd
	 Staj2DptLtgSFEbKqdRfAnr2B4Bp4U6DaY/CfHPOeH3M0hoyS05zgrAmSSmf1h6Vvpexl0o5wUOW
	 q166XgSnVEtNzh0lUYmdlcbq6ohVUwrn/jskptCTElV0riIrFrpmrGuEqr6FOmdNVJvY//zloU1d
	 ZCLLr+rXCPzdd+6IPSv6fmXhjpClXnUMDruRRum0CueHwE1xvos5ImuROLAcnW31OvtElxC/kjKs
	 ZwsGXxzG/8ZLePCqYm5ssTQltiJZ8H2A9WBik/wGORTy59/DeKzYCASLu2X51lZifY++WfqBa3/7
	 1g1Fw7H76HMemv7UlDhtQTeXCmxVnwckkeFkOy5MBVj0c2nIJdcXGXBj74QtEHv1PlyOR+9TVo6+
	 5NYivZgYce1wlnguvEBmQouPvNEeEIUN0EJ0uMyYRBF/kWija1nyLQi6PsfED8hhYsZ0cHapOQC6
	 LV/xkQ215z8fHEWJBjAKYIZKWkgigxhkVamXpQtLuLZsHoa82ArqqoPPOeR/Ms8OGEqK3HmR9/46
	 nwOLgwcDf6tvPSRUJMmUogC54LWNLuufrjP5Zb5xNfoLbQSG/qdtScO6sGLtkY51MaWlHG/I/p+l
	 z63F95eCno7V69vKsZUlwOtMxNGrk26oGvgNiOPcWIQ4j99CCQ4Hfa0La56GBb05sXlpZr9BPvdO
	 p6vp1+
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-USESPAMBG: true
From: Wencong Xu <xuwencong2003@foxmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-sound@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] ALSA: usb-audio: KASAN UAF / null-ptr-deref in
 usb_remove_ep_devs on unbind vs PCM teardown race
Date: Wed, 23 Dec 2026 20:15:40 +0800
X-OQ-MSGID: <179802814046.1723651.8714337818474522887@foxmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============7439843318977663550=="

--===============7439843318977663550==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

I hit a KASAN crash in snd-usb-audio on v6.18.55 and v6.18.68, and verified
that the same logic is still present in current mainline (torvalds/linux
master, sound/usb/card.c). It is a race between sysfs unbinding an
AudioStreaming interface and closing an ALSA PCM substream, which ends up
unregistering the same endpoint device (ep_dev) twice.

Setup: a UAC1 USB audio device with one AudioControl interface (0) and two
AudioStreaming interfaces (1 = playback, 2 = capture), emulated via
raw-gadget on dummy_hcd. Open the playback PCM, run SNDRV_PCM_IOCTL_HW_PARAMS
+ SNDRV_PCM_IOCTL_PREPARE so that interface 1 enters altsetting 1, then
race two threads:

  Thread A (ALSA ioctl):
    snd_pcm_hw_free()
      snd_usb_hw_free()
        snd_usb_lock_shutdown(chip)
        snd_usb_endpoint_close()
          endpoint_set_interface()
            usb_set_interface(chip->dev, 1, 0)
              remove_intf_ep_devs()
                usb_remove_ep_devs()
                  device_unregister(&ep_dev->dev)

  Thread B (sysfs unbind of "<bus>-<port>:1.1"):
    unbind_store()
      device_release_driver_internal()
        usb_unbind_interface()
          usb_audio_disconnect()
            -> chip == USB_AUDIO_IFACE_UNUSED: return (no shutdown wait!)
          usb_set_interface(udev, 1, 0)
            remove_intf_ep_devs()
              usb_remove_ep_devs()
                device_unregister(&ep_dev->dev)

The AudioStreaming interface is claimed by snd-usb-audio with
USB_AUDIO_IFACE_UNUSED as its intfdata in snd_usb_create_stream()
(sound/usb/card.c:299,322). usb_audio_disconnect() returns immediately for
that value without setting chip->shutdown or waiting for chip->usage_count
to drain, so usb_unbind_interface() proceeds to usb_set_interface() while
Thread A is still inside usb_set_interface() for the same interface. Both
threads see the non-NULL endpoint->ep_dev and call device_unregister() on
it without common locking. usb_remove_ep_devs() in
drivers/usb/core/endpoint.c only does:

    struct ep_device *ep_dev = endpoint->ep_dev;
    if (ep_dev) {
        device_unregister(&ep_dev->dev);
        endpoint->ep_dev = NULL;
    }

so the second device_unregister() runs against an already released device.
Depending on the interleaving this shows up as a null-ptr-deref in
klist_del() (6.18.68) or a slab-use-after-free in sysfs_unmerge_group()
(6.18.55):

  BUG: KASAN: null-ptr-deref in klist_del+0x2c/0xc0
  Read of size 8 at addr 0000000000000058 by task poc/8121
  CPU: 0 UID: 0 PID: 8121 Comm: poc Not tainted 6.18.68 #1 PREEMPT(full)
  Call Trace:
   klist_del+0x2c/0xc0
   device_del+0x1b6/0x5f0
   device_unregister+0x1e/0x90
   usb_remove_ep_devs+0x35/0x60
   usb_set_interface+0x51c/0xcb0
   usb_unbind_interface+0x3fd/0x560
   device_release_driver_internal+0x335/0x540
   unbind_store+0x134/0x160
   kernfs_fop_write_iter+0x2ed/0x3e0
   vfs_write+0x74b/0x7e0
   ksys_write+0xee/0x1b0
   do_syscall_64+0x8e/0xfa0

and on 6.18.55 the same race gives:

  BUG: KASAN: slab-use-after-free in sysfs_unmerge_group+0x1f/0xd0
  Read of size 8 at addr ffff888025b3a040 by task poc/7950
  Call Trace:
   sysfs_unmerge_group+0x1f/0xd0
   dpm_sysfs_remove+0x72/0x90
   device_del+0x190/0x5f0
   device_unregister+0x1e/0x90
   usb_remove_ep_devs+0x35/0x60
   usb_set_interface+0x51a/0xc20
   usb_unbind_interface+0x3fd/0x560
   device_release_driver_internal+0x32b/0x530
   unbind_store+0x134/0x160
   ...
  Allocated by task 7851:
   usb_create_ep_devs+0x3c/0x150
   usb_set_interface+0xb63/0xc20
   endpoint_set_interface+0xe1/0x470
   snd_usb_endpoint_prepare+0x114/0x2e0
   snd_usb_pcm_prepare+0x155/0x770
   ...

Depending on the interleaving, the HW_FREE thread can also be the one
hitting the same klist_del() crash via snd_pcm_hw_free() ->
snd_usb_hw_free() -> snd_usb_endpoint_close() -> endpoint_set_interface()
-> usb_set_interface() -> usb_remove_ep_devs().

Reproducer: a standalone C program (poc.c, attached) that emulates the
UAC1 device on dummy_hcd, prepares the playback PCM (verifying
bInterfaceSubClass == AudioStreaming and bAlternateSetting == 1 for
interface 1), then barrier-aligns SNDRV_PCM_IOCTL_HW_FREE against writing
"<bus>-<port>:1.1" to /sys/bus/usb/drivers/snd-usb-audio/unbind with a
random 0..500us delay on each side. It needs root and a KASAN kernel with
CONFIG_USB_RAW_GADGET, CONFIG_USB_DUMMY_HCD, CONFIG_SND_USB_AUDIO and
CONFIG_SND_PCM, and triggers the crash within a few rounds on both 6.18.55
and 6.18.68. No fault injection is involved.

Possible fix directions:

1. Handle USB_AUDIO_IFACE_UNUSED in usb_audio_disconnect(): under
   register_mutex, find the owning snd_usb_audio chip for the parent USB
   device, bump chip->shutdown and wait for active shutdown refcounts
   (chip->usage_count in 6.18.y / snd_refcount in mainline) to drain and
   disconnect card components before returning to usb_unbind_interface(),
   so usb_set_interface() is serialized with snd_usb_hw_free().

2. Defense in depth in usb_remove_ep_devs(): using
   xchg(&endpoint->ep_dev, NULL) would avoid double device_unregister() on
   the same ep_dev, though by itself it would not fix the underlying
   concurrent usb_set_interface() race on iface->cur_altsetting.

I can also send the reproducer inline if attachments are not convenient,
and I am happy to test any proposed patch.

Thanks,
Wencong Xu

--===============7439843318977663550==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename="poc.c"
MIME-Version: 1.0

// SPDX-License-Identifier: GPL-2.0
/*
 * PoC: snd-usb-audio double device_unregister race
 * (sysfs unbind of an AudioStreaming interface vs ALSA PCM HW_FREE).
 *
 * Emulates a UAC1 USB audio device (AudioControl + 2 AudioStreaming
 * interfaces) via /dev/raw-gadget + dummy_hcd.  Opens the playback PCM and
 * puts interface 1 into altsetting 1 (HW_PARAMS + PREPARE), then races:
 *
 *   thread A: SNDRV_PCM_IOCTL_HW_FREE -> snd_usb_endpoint_close
 *             -> usb_set_interface(dev, 1, 0)
 *   thread B: write "<bus>-<port>:1.1" to
 *             /sys/bus/usb/drivers/snd-usb-audio/unbind
 *             -> usb_unbind_interface -> usb_set_interface(dev, 1, 0)
 *
 * Both paths call remove_intf_ep_devs() -> usb_remove_ep_devs() ->
 * device_unregister(&ep_dev->dev) on the same ep_dev; the second
 * unregister hits a freed/cleared device:
 *   6.18.68: BUG: KASAN: null-ptr-deref in klist_del+0x2c
 *   6.18.55: BUG: KASAN: slab-use-after-free in sysfs_unmerge_group+0x1f
 *
 * Build: gcc -O1 -pthread -static poc.c -o poc
 * Run as root on a KASAN kernel: ./poc [rounds=3D100] [jitter_us=3D500]
 * Needs CONFIG_USB_RAW_GADGET, CONFIG_USB_DUMMY_HCD, CONFIG_SND_USB_AUDIO,
 * CONFIG_SND_PCM.
 */
#define _GNU_SOURCE
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/types.h>
#include <linux/usb/ch9.h>
#include <pthread.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <sound/asound.h>

#if defined(__has_include)
# if __has_include(<linux/usb/raw_gadget.h>)
#  include <linux/usb/raw_gadget.h>
#  define HAVE_RAW_GADGET_HDR 1
# endif
#endif
#ifndef HAVE_RAW_GADGET_HDR
#define UDC_NAME_LENGTH_MAX 128
struct usb_raw_init { __u8 driver_name[UDC_NAME_LENGTH_MAX]; __u8 device_name=
[UDC_NAME_LENGTH_MAX]; __u8 speed; };
struct usb_raw_event { __u32 type; __u32 length; __u8 data[]; };
struct usb_raw_ep_io { __u16 ep; __u16 flags; __u32 length; __u8 data[]; };
#define USB_RAW_EVENT_CONTROL     2
#define USB_RAW_IOCTL_INIT        _IOW('U', 0, struct usb_raw_init)
#define USB_RAW_IOCTL_RUN         _IO('U', 1)
#define USB_RAW_IOCTL_EVENT_FETCH _IOR('U', 2, struct usb_raw_event)
#define USB_RAW_IOCTL_EP0_WRITE   _IOW('U', 3, struct usb_raw_ep_io)
#define USB_RAW_IOCTL_EP0_READ    _IOWR('U', 4, struct usb_raw_ep_io)
#define USB_RAW_IOCTL_CONFIGURE   _IO('U', 9)
#define USB_RAW_IOCTL_VBUS_DRAW   _IOW('U', 10, __u32)
#define USB_RAW_IOCTL_EP0_STALL   _IO('U', 12)
#endif

#ifndef USB_DT_DEVICE_QUALIFIER
#define USB_DT_DEVICE_QUALIFIER 6
#endif

static const uint8_t dev_desc[18] =3D {
    18, USB_DT_DEVICE, 0x00, 0x02, 0, 0, 0, 64,
    0x2b, 0x1a, /* idVendor 0x1a2b */
    0x4d, 0x3c, /* idProduct 0x3c4d */
    0x00, 0x01, 0, 0, 0, 1,
};

/* UAC1: iface 0 =3D AudioControl, iface 1 =3D playback (alt1 ep 0x01),
 *       iface 2 =3D capture (alt1 ep 0x82). */
static const uint8_t cfg_desc[] =3D {
    0x09, 0x02, 0x99, 0x00, 0x03, 0x01, 0x00, 0x80, 0x32,
    0x09, 0x04, 0x00, 0x00, 0x00, 0x01, 0x01, 0x00, 0x00,
    0x0a, 0x24, 0x01, 0x00, 0x01, 0x1f, 0x00, 0x02, 0x01, 0x02,
    0x0c, 0x24, 0x02, 0x01, 0x01, 0x01, 0x00, 0x02, 0x03, 0x00, 0x00, 0x00,
    0x09, 0x24, 0x03, 0x02, 0x01, 0x03, 0x00, 0x01, 0x00,
    0x09, 0x04, 0x01, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00,
    0x09, 0x04, 0x01, 0x01, 0x01, 0x01, 0x02, 0x00, 0x00,
    0x07, 0x24, 0x01, 0x01, 0x00, 0x01, 0x00,
    0x0b, 0x24, 0x02, 0x01, 0x02, 0x02, 0x10, 0x01, 0x80, 0xbb, 0x00,
    0x09, 0x05, 0x01, 0x09, 0xc0, 0x00, 0x01, 0x00, 0x00,
    0x07, 0x25, 0x01, 0x00, 0x00, 0x00, 0x00,
    0x09, 0x04, 0x02, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00,
    0x09, 0x04, 0x02, 0x01, 0x01, 0x01, 0x02, 0x00, 0x00,
    0x07, 0x24, 0x01, 0x01, 0x00, 0x01, 0x00,
    0x0b, 0x24, 0x02, 0x01, 0x02, 0x02, 0x10, 0x01, 0x80, 0xbb, 0x00,
    0x09, 0x05, 0x82, 0x05, 0xc0, 0x00, 0x01, 0x00, 0x00,
    0x07, 0x25, 0x01, 0x00, 0x00, 0x00, 0x00,
};

static int raw_fd =3D -1;
static pthread_t evt_tid;
static volatile int evt_stop;
static volatile int configured;

static void noop_sig(int sig) { (void)sig; }

static void handle_ctl(int fd, const struct usb_ctrlrequest *c)
{
    uint8_t data[512];
    size_t n =3D 0;
    uint16_t wl =3D c->wLength;
    int in =3D (c->bRequestType & USB_DIR_IN) !=3D 0;

    memset(data, 0, sizeof(data));
    if ((c->bRequestType & USB_TYPE_MASK) =3D=3D USB_TYPE_STANDARD) {
        if (c->bRequest =3D=3D USB_REQ_GET_DESCRIPTOR) {
            uint8_t type =3D c->wValue >> 8;
            if (type =3D=3D USB_DT_DEVICE) {
                memcpy(data, dev_desc, sizeof(dev_desc));
                n =3D sizeof(dev_desc);
            } else if (type =3D=3D USB_DT_CONFIG) {
                memcpy(data, cfg_desc, sizeof(cfg_desc));
                n =3D sizeof(cfg_desc);
            } else if (type =3D=3D USB_DT_DEVICE_QUALIFIER) {
                static const uint8_t q[10] =3D { 10, USB_DT_DEVICE_QUALIFIER,=
 0, 2, 0, 0, 0, 64, 1, 0 };
                memcpy(data, q, sizeof(q));
                n =3D sizeof(q);
            }
        } else if (c->bRequest =3D=3D USB_REQ_SET_CONFIGURATION) {
            ioctl(fd, USB_RAW_IOCTL_VBUS_DRAW, (unsigned long)100);
            ioctl(fd, USB_RAW_IOCTL_CONFIGURE, 0);
            configured =3D 1;
        } else if (c->bRequest =3D=3D USB_REQ_GET_CONFIGURATION) {
            data[0] =3D 1;
            n =3D 1;
        } else if (c->bRequest =3D=3D USB_REQ_GET_INTERFACE) {
            data[0] =3D 0;
            n =3D 1;
        } else if (c->bRequest =3D=3D USB_REQ_GET_STATUS) {
            n =3D 2;
        }
    } else if (in) {
        n =3D wl; /* class IN: return zeros */
    }
    if (n > wl)
        n =3D wl;

    uint8_t buf[sizeof(struct usb_raw_ep_io) + 512];
    struct usb_raw_ep_io *io =3D (struct usb_raw_ep_io *)buf;
    io->ep =3D 0;
    io->flags =3D 0;
    if (in && wl) {
        io->length =3D (uint32_t)n;
        if (n)
            memcpy(io->data, data, n);
        if (ioctl(fd, USB_RAW_IOCTL_EP0_WRITE, io) < 0)
            ioctl(fd, USB_RAW_IOCTL_EP0_STALL, 0);
    } else {
        io->length =3D wl > 512 ? 512 : wl;
        ioctl(fd, USB_RAW_IOCTL_EP0_READ, io);
    }
}

static void *evt_loop(void *arg)
{
    int fd =3D (int)(intptr_t)arg;
    uint8_t buf[sizeof(struct usb_raw_event) + 64];

    while (!evt_stop) {
        struct usb_raw_event *ev =3D (struct usb_raw_event *)buf;
        memset(buf, 0, sizeof(buf));
        ev->length =3D 64;
        if (ioctl(fd, USB_RAW_IOCTL_EVENT_FETCH, ev) < 0) {
            if (errno =3D=3D EINTR)
                continue;
            break;
        }
        if (ev->type =3D=3D USB_RAW_EVENT_CONTROL && ev->length >=3D sizeof(s=
truct usb_ctrlrequest)) {
            struct usb_ctrlrequest c;
            memcpy(&c, ev->data, sizeof(c));
            handle_ctl(fd, &c);
        }
    }
    return NULL;
}

static int gadget_up(void)
{
    struct usb_raw_init init;

    raw_fd =3D open("/dev/raw-gadget", O_RDWR);
    if (raw_fd < 0)
        return -1;
    memset(&init, 0, sizeof(init));
    strcpy((char *)init.driver_name, "dummy_udc");
    strcpy((char *)init.device_name, "dummy_udc.0");
    init.speed =3D USB_SPEED_HIGH;
    evt_stop =3D 0;
    configured =3D 0;
    if (ioctl(raw_fd, USB_RAW_IOCTL_INIT, &init) < 0 ||
        ioctl(raw_fd, USB_RAW_IOCTL_RUN, 0) < 0 ||
        pthread_create(&evt_tid, NULL, evt_loop, (void *)(intptr_t)raw_fd) !=
=3D 0) {
        close(raw_fd);
        raw_fd =3D -1;
        return -1;
    }
    return 0;
}

static void gadget_down(void)
{
    if (raw_fd < 0)
        return;
    evt_stop =3D 1;
    pthread_kill(evt_tid, SIGUSR1);
    close(raw_fd);
    raw_fd =3D -1;
    struct timespec ts =3D { 0, 200 * 1000 * 1000 };
    pthread_timedjoin_np(evt_tid, NULL, &ts);
}

static int usb_card_num(void)
{
    FILE *f =3D fopen("/proc/asound/cards", "r");
    char line[256];
    int card =3D -1;

    if (!f)
        return -1;
    while (fgets(line, sizeof(line), f)) {
        if (strstr(line, "USB-Audio")) {
            int c;
            if (sscanf(line, " %d", &c) =3D=3D 1) {
                card =3D c;
                break;
            }
        }
    }
    fclose(f);
    return card;
}

static int find_as_iface(char *out, size_t cap)
{
    DIR *d =3D opendir("/sys/bus/usb/drivers/snd-usb-audio");
    struct dirent *de;
    int ret =3D -1;

    if (!d)
        return -1;
    while ((de =3D readdir(d))) {
        size_t len =3D strlen(de->d_name);
        if (len > 4 && !strcmp(de->d_name + len - 4, ":1.1")) {
            snprintf(out, cap, "%s", de->d_name);
            ret =3D 0;
            break;
        }
    }
    closedir(d);
    return ret;
}

static int get_altsetting(const char *ifname)
{
    char path[256], buf[16];
    int fd, n;

    snprintf(path, sizeof(path), "/sys/bus/usb/devices/%s/bAlternateSetting",=
 ifname);
    fd =3D open(path, O_RDONLY);
    if (fd < 0)
        return -1;
    n =3D (int)read(fd, buf, sizeof(buf) - 1);
    close(fd);
    if (n <=3D 0)
        return -1;
    buf[n] =3D '\0';
    return atoi(buf);
}

/* Open the playback PCM and run HW_PARAMS(any) + PREPARE. */
static int prep_pcm(int card)
{
    char path[32];
    struct snd_pcm_hw_params hw;
    unsigned int i;
    int fd;

    snprintf(path, sizeof(path), "/dev/snd/pcmC%dD0p", card);
    fd =3D open(path, O_RDWR | O_NONBLOCK);
    if (fd < 0)
        return -1;

    memset(&hw, 0, sizeof(hw));
    for (i =3D SNDRV_PCM_HW_PARAM_FIRST_MASK; i <=3D SNDRV_PCM_HW_PARAM_LAST_=
MASK; i++)
        memset(&hw.masks[i - SNDRV_PCM_HW_PARAM_FIRST_MASK], 0xff, sizeof(str=
uct snd_mask));
    for (i =3D SNDRV_PCM_HW_PARAM_FIRST_INTERVAL; i <=3D SNDRV_PCM_HW_PARAM_L=
AST_INTERVAL; i++)
        hw.intervals[i - SNDRV_PCM_HW_PARAM_FIRST_INTERVAL].max =3D ~0U;
    hw.rmask =3D ~0U;
    hw.info =3D ~0U;

    if (ioctl(fd, SNDRV_PCM_IOCTL_HW_PARAMS, &hw) < 0 ||
        ioctl(fd, SNDRV_PCM_IOCTL_PREPARE) < 0) {
        close(fd);
        return -1;
    }
    return fd;
}

static char g_ifname[64];
static pthread_barrier_t g_bar;
static unsigned int g_delay_a, g_delay_b;

static void *unbind_thread(void *arg)
{
    char buf[128];
    int fd, n;

    (void)arg;
    pthread_barrier_wait(&g_bar);
    if (g_delay_b)
        usleep(g_delay_b);
    fd =3D open("/sys/bus/usb/drivers/snd-usb-audio/unbind", O_WRONLY);
    if (fd < 0)
        return NULL;
    n =3D snprintf(buf, sizeof(buf), "%s\n", g_ifname);
    (void)write(fd, buf, (size_t)n);
    close(fd);
    return NULL;
}

static uint64_t rng =3D 0x9e3779b97f4a7c15ULL;

static unsigned int rand_us(unsigned int max)
{
    rng ^=3D rng << 13;
    rng ^=3D rng >> 7;
    rng ^=3D rng << 17;
    return max ? (unsigned int)(rng % (max + 1ULL)) : 0;
}

int main(int argc, char **argv)
{
    int rounds =3D argc > 1 ? atoi(argv[1]) : 100;
    unsigned int jitter =3D argc > 2 ? (unsigned int)atoi(argv[2]) : 500;
    int r;

    setvbuf(stdout, NULL, _IONBF, 0);
    signal(SIGUSR1, noop_sig);

    for (r =3D 0; r < rounds; r++) {
        int card, fd;
        char path[32];
        pthread_t tb;

        if (gadget_up() < 0) {
            perror("gadget_up");
            return 1;
        }
        card =3D -1;
        for (int i =3D 0; i < 1500; i++) {
            card =3D usb_card_num();
            if (configured && card >=3D 0)
                break;
            usleep(2000);
        }
        if (card < 0) {
            gadget_down();
            continue;
        }
        snprintf(path, sizeof(path), "/dev/snd/pcmC%dD0p", card);
        if (access(path, F_OK) < 0 || find_as_iface(g_ifname, sizeof(g_ifname=
)) < 0) {
            gadget_down();
            usleep(100000);
            continue;
        }

        fd =3D prep_pcm(card);
        if (fd < 0 || get_altsetting(g_ifname) !=3D 1) {
            fprintf(stderr, "[%d] prep failed (alt=3D%d errno=3D%d)\n", r,
                    get_altsetting(g_ifname), errno);
            if (fd >=3D 0)
                close(fd);
            gadget_down();
            usleep(100000);
            continue;
        }

        g_delay_a =3D rand_us(jitter);
        g_delay_b =3D rand_us(jitter);
        pthread_barrier_init(&g_bar, NULL, 2);
        pthread_create(&tb, NULL, unbind_thread, NULL);
        pthread_barrier_wait(&g_bar);
        if (g_delay_a)
            usleep(g_delay_a);
        ioctl(fd, SNDRV_PCM_IOCTL_HW_FREE, 0);
        pthread_join(tb, NULL);
        pthread_barrier_destroy(&g_bar);
        close(fd);

        printf("[%d] raced %s (A=3D%u B=3D%u)\n", r, g_ifname, g_delay_a, g_d=
elay_b);

        gadget_down();
        for (int i =3D 0; i < 500 && usb_card_num() >=3D 0; i++)
            usleep(1000);
        usleep(50000);
    }
    printf("done without crash (%d rounds)\n", rounds);
    return 0;
}

--===============7439843318977663550==--

