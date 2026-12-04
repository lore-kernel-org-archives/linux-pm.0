Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370414;
	b=GA/RCy3KY0gwLFs70K2A3xIhUTD7Dk7z0ljrVKitevqgUEn86gyIvy8toXMoCNxxPgcR
	 PJdCWeF+FFD+QrFBFVZao1K4lONQGcM70Q9LhA2iPOpAFXn8crIVEjhhE9kTNGGWYnUzX
	 3gF9aai6rmd7q+VhHReCgTRzOGUdAKXW6QyRYSWSVI3SLBxPRSnWWCdloWhlX4qwRsF8B
	 ptVCFQmh4RmOmjD9ohxz8OCSIqQnOk2kuG/s55rlC2g4Ycy6NlTzG0YRvMKr6kRPCmetU
	 sBhsoVSwqGYHaePFtDSGSM55QiJbqEfrzEzwVjJTzqCKpaRLzEhmsnvgvDzg621Dckg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370414;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rVPKVITEiqeFd8N3WHYT1CMPhU9U57MnyxwtMfbm65w=;
	b=vME+TFBINEp381BxAHCIkeItyXgVFGibYxOq73Rrq1wvm5bHgEkCTJ5IrteDswe6j1JB
	 BcNJifzN6ch38jln1DbcetVtlejIxTjy1Nwsng1nJKK11fdZILd7eUmeyPbav9TGLHpHA
	 oEarQnojlA8mhQvL3C2qNJrwW7SvWXdaBHzatlG7CF2bF7Kqm1BwKcYNixEtztpyD0Yv6
	 p/Bfb0h6Yl61dmN7ZdLfXw6HYiGOHZAfbqK1XPz2seB+RrMVYWF0tk3TA9RiCCf7lf+Kf
	 rbjU+D1BcrYluM2o8jOxRbwNPnPNx9sxUDuOVfmaPtwon00ZMuiFu2JDhxNAwhpvyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coh9OXVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8350606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coh9OXVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D1931F00937
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370414;
	bh=rVPKVITEiqeFd8N3WHYT1CMPhU9U57MnyxwtMfbm65w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=coh9OXVcSwgci+VWCo+LlRB19R0kw1/VWJrNAtYtTJeNKPoVAeSFDi/bCN7Dt5UcX
	 aNx6feDUc02Zf81/4Lw5tIG892kiE0h0DAdas4Ka0nOvOBR/08Fais0uhYJhbhtT8L
	 gyhzXuXq3iLlPgjju0mYCW46vkhmIGIGZ71xeF7pejXlx53CuUnCSzBam3q3V14nBZ
	 qA6nJ85uJCSJnpchsIUCs0Y+pzo86inAmOL8FcD8o4zESoUued9T8dIUIHzvP8I1HY
	 V4v47FA2Fbz3p6E6gUk5aKgXcFLKBqD1/hdMlPaA8hmsb7GX/MDBdfmuAS/NTvVBQJ
	 YYJ7BnIiceUvg==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso744268a12.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:46:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmIwewDlRbN1M1Tw1IkOa5TgxIl3Yc0mlZAsD+CXYr3MAAQlQzKJLeHBLN/NASu9yCwZpaHO9S/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z93XasLUswSrpb1OqfH/lusVB0hOiEUJmmjxWRInKmTaoLHPpyc
	wF1usjWdKmJhhb2gCRcbX4Tj+xBE0CFYXMWz8vva8VHg10Mb6qN0TiGk7SvpsU12KFA8rjNxx3Z
	b6vDWkrecdfjpqioyO0K9Qfw7CVthCiU=
X-Received: by 2002:a05:6402:4598:b0:6bc:a904:b39f with SMTP id
 4fb4d7f45d1cf-6bcbf046dc1mr630215a12.0.1796370413360; Thu, 03 Dec 2026
 23:46:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
From: Saravana Kannan <saravanak@kernel.org>
Date: Thu, 3 Dec 2026 23:46:42 -0800
X-Gmail-Original-Message-ID: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
X-Gm-Features: Aa3M54oi7V8b4yH40XbHnNrVX_O2ze0n5HAVZPe6XXOiSCHd1_5pQHhgvJk1Lqg
Message-ID: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> In case sync_state has been temporarily paused, a supplier device may be =
put
> on the deferred_sync list to be handled when sync_state is resumed. The
> device could be removed before that happens, which would lead to a
> use-after-free.
>
> Fix this by holding a reference to the device while it's on deferred_sync
> list. Let's drop the reference when it's removed from the list in
> device_links_supplier_sync_state_resume() or from
> device_links_driver_cleanup().
>
> Now as dev->links.defer_sync is shared between deferred_sync and the
> transient lists used to call sync_state, the two cases can't easily be
> distinguished when deciding who owns the reference for the device. Let's
> therefore add a separate list node, links.sync_list, for the transient
> lists, so each node and its reference have a single owner.
>
> Note that, the put_device() calls are done outside device_links_lock to
> prevent a potential deadlock, in case it triggers the release path to run
> for the device.
>
> Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>
> Changes in v2:
>         - Move the calls to put_device() outside of device_links_lock. Sa=
shiko.

Can't we just delete the device from the deferred_sync list in
device_del()? Wouldn't that be a much simpler change?

-Saravana

>
> ---
>  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
>  include/linux/device.h |  2 ++
>  2 files changed, 31 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..1c394714d6b1 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struc=
t device *dev,
>          */
>         dev_set_state_synced(dev);
>
> -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
>                 return;
>
>         get_device(dev);
> -       list_add_tail(&dev->links.defer_sync, list);
> +       list_add_tail(&dev->links.sync_list, list);
>  }
>
>  /**
> @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct lis=
t_head *list,
>  {
>         struct device *dev, *tmp;
>
> -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> -               list_del_init(&dev->links.defer_sync);
> +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> +               list_del_init(&dev->links.sync_list);
>
>                 if (dev !=3D dont_lock_dev)
>                         device_lock(dev);
> @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
>
>  void device_links_supplier_sync_state_resume(void)
>  {
> -       struct device *dev, *tmp;
> +       struct device *dev;
>         LIST_HEAD(sync_list);
>
>         device_links_write_lock();
> @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void=
)
>                 goto out;
>         }
>         defer_sync_state_count--;
> -       if (defer_sync_state_count)
> -               goto out;
>
> -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sy=
nc) {
> -               /*
> -                * Delete from deferred_sync list before queuing it to
> -                * sync_list because defer_sync is used for both lists.
> -                */
> +        /* Stop if sync_state got paused while unlocked. */
> +       while (!defer_sync_state_count) {
> +               dev =3D list_first_entry_or_null(&deferred_sync, struct d=
evice,
> +                                              links.defer_sync);
> +               if (!dev)
> +                       break;
> +
>                 list_del_init(&dev->links.defer_sync);
>                 __device_links_queue_sync_state(dev, &sync_list);
> +
> +               device_links_write_unlock();
> +               put_device(dev);
> +               device_links_write_lock();
>         }
>  out:
>         device_links_write_unlock();
> @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
>
>  static void __device_links_supplier_defer_sync(struct device *sup)
>  {
> -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)=
)
> +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)=
) {
> +               get_device(sup);
>                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> +       }
>  }
>
>  static void device_link_drop_managed(struct device_link *link)
> @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
>  void device_links_driver_cleanup(struct device *dev)
>  {
>         struct device_link *link, *ln;
> +       bool put =3D false;
>
>         device_links_write_lock();
>
> @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *d=
ev)
>                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
>         }
>
> -       list_del_init(&dev->links.defer_sync);
> +       if (!list_empty(&dev->links.defer_sync)) {
> +               list_del_init(&dev->links.defer_sync);
> +               put =3D true;
> +       }
>         __device_links_no_driver(dev);
>
>         device_links_write_unlock();
> +
> +       if (put)
> +               put_device(dev);
>  }
>
>  /**
> @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device =
*dev, void *data)
>         dev_warn(sup, "Timed out. Forcing sync_state()\n");
>         dev_set_state_synced(sup);
>         get_device(sup);
> -       list_add_tail(&sup->links.defer_sync, data);
> +       list_add_tail(&sup->links.sync_list, data);
>
>         return 0;
>  }
> @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
>         INIT_LIST_HEAD(&dev->links.consumers);
>         INIT_LIST_HEAD(&dev->links.suppliers);
>         INIT_LIST_HEAD(&dev->links.defer_sync);
> +       INIT_LIST_HEAD(&dev->links.sync_list);
>         dev->links.status =3D DL_DEV_NO_DRIVER;
>         dev_assign_dma_coherent(dev, dma_default_coherent);
>         swiotlb_dev_init(dev);
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 6b082c638d45..ba6879502b60 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -485,12 +485,14 @@ enum device_removable {
>   * @suppliers: List of links to supplier devices.
>   * @consumers: List of links to consumer devices.
>   * @defer_sync: Hook to global list of devices that have deferred sync_s=
tate.
> + * @sync_list: Hook to a transient list of devices queued for sync_state=
.
>   * @status: Driver status information.
>   */
>  struct dev_links_info {
>         struct list_head suppliers;
>         struct list_head consumers;
>         struct list_head defer_sync;
> +       struct list_head sync_list;
>         enum dl_dev_state status;
>  };
>
> --
> 2.43.0
>
