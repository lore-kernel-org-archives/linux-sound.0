Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796164137;
	b=duZWaV3k21g1bAe2M/JU+mJ2SlndUEne5Hsai8kgrBYcrE07QlxIlq5qiYiypis5r8KP
	 zLLwMwIhklQdmDOD5PiU+dtQjtx7BsM0rd7X7mEShnP+d9muc6gcmILG9wqmHFhpTwa+0
	 Vs414FkcMRziAzM2H8ydkfneY4uLDHEuYGkgUfa3UHnFuGXPN4UfQ21N7s+j0pXhCjbyI
	 61NuCoMhpMlA6oXhlo90LUyTT7aOoEl4t6qHa75yS2HVLuT2LFTA0H2ZXZ1bYi79uPp0i
	 0Ly1Q5pvKms+Wp4w4jpr3cEuvsUdb82AYGu3GaLZqURejSm7g87pXWbUwluSn/lUqnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
	b=xNST2VGl+aIueTZ1FApFExLi0NqaizP5CuqstExquhKAaM2ckM8wZeiW70ZAo+zSWmMX
	 sqUmj3/mtjJM+8i+i2T4w1rkMDDBV9ul6Uzrmf+m2YJrvVNXOk2mM2FpxF+I4xTQUoXRA
	 Z2pWGpXmH6g9rAOSDM3+MFKT+cH2KzZeuDIo4V7hmVEUKov8GJepH7dPpgpiMAzBdWWFF
	 3C7DosQIMA6+75hQUYNcz20glpnxDbhNDS75dwxeW/ZNkAQw4Tp7xH5l9Qg89fUv+LFnN
	 Wby+3pcE+ink5fjtTUYQKZm6QtwhZynYNSek9+BvYXBhGq40Bnr+BzbiP8QHId0cT9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd;
	arc=fail smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3918606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3918606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71af0656bedso7575568eaf.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164136; cv=none;
        d=google.com; s=arc-20260327;
        b=E3HPYkNEe5SSKISDrdKpj4SyZzEHQM9fZ014nScwt9k3OEgPbrjG5D6Spv+sPMh4Gk
         4BHgmL/0RLyYkib+DGVHPA6/IiGQWYbB9w9LFm8j7wBD/Wp+zFbpUVCj4oVAiMfQg1oc
         BAL66C5DJAdiAQEjSbzad5c7liGptOUyCTjbzIXYbDm/mNm06lp1pMtGZdlosauhnGge
         1cSJMS2F+cwB5vI6vgOK4w0jHx4JyoQwiRXTItwQvM2fWIXQRBNWqkeWx5D2PhbR5DdE
         21dnM+NpArtvpk4XgQi78Dib3YSGnigCTGZwPnZrX8yfrwPi/U0J2YsqOxli309Kc1JG
         ilqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        fh=u3eSffPVop0keviTIwSoW3H838z4431uSISalWPY4ME=;
        b=KX1uItnnXQeYAL1Z6i7AWdi/tp9jlKrI+9sJJ91G/nsas5hmhkSkUqTnSMmIG3Ww3x
         HuPcqQSWc9Wt0yvg+T2G1C3eFh8bixMm36Ux2Qz/cBlcszFCR6WKQnM+jYTfeoqWDSTp
         eoV0YPLGuQdOAeyTds+K8aQVM7UU6IYFnkkHcPY7LNuue5CuLddvWykr1HjxshQc5tnJ
         Wq2kVzc42WYD7AEnqnXSLVMkqgzaVXwWelB2ZtStNZEzMnE2TPufap11t51KXtWJ0Wq5
         7OYaVdWm0YR7Fb5wrYeYslJJQNfZ4fQBkVGe7J7q/kl5CLYYHJALk0hyVjViv5kLIXCB
         AqLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164136; x=1796768936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=EVHuiBmd4x/Ne6DWE4FfCHuHtaQmak9e64hvDvC/Uz4kaTAfHd8KaVNO8TZBqxf/Us
         TS1Gmv47lzwBjH2u4/SjAeHQk2HR6q1Oo2XDuj7r41g3jpnXVLw4Id4fcdFr3x/S5lgg
         1LwDtaCZ/pyiJPjetrH9dS95CWcH73gSO2LhxzsLPX9sENAlbIvKrU1oG41CqdzHYm1s
         6StoKWOdhbmNdnIooV+heWMYjiwXfQSJNbnuU7a+nphOBSFys/Zy0igaBMqA738J55PA
         0gIDGwBDupRzSTkHdjcBLTuwEmFuuaOTAeJmTdOw8PauwINT7gOxvUpd1B3RzkiHj+np
         IOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164136; x=1796768936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=jUV13IKCgPonwSv0C/lepS8AlYwAFpBE+WYIw4fgiOwNwmIe+qSOFJX4MvS5iahEVV
         QEsFnqSlu7Oxq0I9zT6Ga49EGUUX25LUmxBu9cBtwC5G5gOMIrm6WHrAkeyelgocjfGy
         fDIavyX9SI4BIgyXsW818CDQ+mqL+oQ/gqPu+vyQPq61753/maR0gwd7Qeunq29DvPBm
         53CEeLsv6iDCgW8kxZVR2Wlw7iasOWzrkw3l592BexF+6rB0QUSPvxBZtnLYPgAgt3km
         a4b5dltB3Sap9pxRL6uR7DRMmmlGcoHnx+O6Cen8YtEMkBMnOg6qEpMmKtazPTjHs5sU
         NLFg==
X-Forwarded-Encrypted: i=1; AL+hErEduumLYRic/B48GcAeVRjm7IvWiyLYioR1cpUYB5+Tlq8ehyxg60tpz2EBjQ8u//jLsWPytyMu6mjZAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n9uSBeyKh8D2I9apw8EYwexp9c66yWKJW56gFGDQf22mugA9D
	7/sSrFqki1TODzbKxtBalUkj+MOKwLtBz3VoAsxDRM8FHzZFAak6xgkDZ0ewPqwywsR3KmDfjxw
	fDqPQmP9D+v0WGubSjNWnVXw83/3ReSk=
X-Gm-Gg: AZFdTZeh+v4mNVX3Wg5X2eXbfuYJ7VDrJJ8cTeuv+8xayiYRm+DPUdcw79/OBUP9Njp
	Kp3DBZKlXdoUalm70PNNcL6CscZkqyPfCpHdSFvvCcZfQ6lsa7v54aBDOg1UlsdQK+Edd9Q0GgG
	IJ1QJG3viVgiD8A8wkHMin0AUXuMLY2PLawk6/nze3QzZ7MzR0ODwAFy1n5UozykkJJlD2HEKuA
	Zro6huhLJwFTRrbBsd9oKPzJHb+s0pcq7VZob/f8QBvCuWevokUdrNXn2Jj9MMwJ3+pInhv1SY2
	s/YtL01qtw1Sq1AfdjQvu8XtAInCGN7o3VDwz1UuyNsRWeRH9+AFc0eE3JDVk0sALmRVOPOwePd
	ZlRbm/hgUSfOTZWMQ1Qlek8icvJGXRs6PmOriKvRB45HOv/9EZNIxDZeh9MKvbFlw1OehznP1CY
	H7UnROMPg0lpUyYG+nhSc/cp9zGHLA0/gJ9JCV5lEM8R9U
X-Received: by 2002:a05:6820:2ad3:b0:71a:eb63:f390 with SMTP id
 006d021491bc7-71b39504caamr26443326eaf.57.1796164135856; Tue, 01 Dec 2026
 14:28:55 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com> <877bjdai6n.wl-tiwai@suse.de>
In-Reply-To: <877bjdai6n.wl-tiwai@suse.de>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Wed, 2 Dec 2026 03:28:44 +0500
X-Gm-Features: Aa3M54ooDWPjn1wMvrnU0SiyeRvOwTo1dWfmQjfL3RPrGIYZzb3Y3_YRWvKFSUE
Message-ID: <CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls,
 on the component framework
To: Takashi Iwai <tiwai@suse.de>
Cc: jikos@kernel.org, bentiss@kernel.org, tiwai@suse.com, perex@perex.cz, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 19, 2026 at 7:17=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> Mikhail, this can't work for upstreaming.  You expanded your series in
> the very last day of the 7.3 quite significantly.  That makes all
> patches mandatory to be reviewed again, and it means that it's not for
> 7.4 but for 7.5 in the next year.
>
> And for 7.5 stuff, now is the worst time for review, as the merge
> window for 7.4 was opened today.  So either have patience for the
> future, or try to fit with the kernel development cycle.
>

Hi Takashi,

A gentle ping on this series for 7.5. v10 still applies to your
for-next without changes.

--=20
Thanks,
Mikhail
