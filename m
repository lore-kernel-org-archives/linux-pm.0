Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323536;
	b=I7ADvTlYZsF2dV7ZXrcrkUbZwedAqS4YDJ4EEO0ozwM4VQ1NJOfYU9HhaRwJcZU7Tsne
	 ezbu4pEhN0tLxUppV+hB4habbwGXAWaCJKpxVkuZtQ7B4Uc0HeqQeMNdcp2vJ0t5Zebkz
	 EEaAJTpIKv4APzEr9WoKesLGzkbVGgmkh+/a8ppQEjrlB8kr3wxNhBcD1lF+Qsjfslivq
	 YfxOUqCQuSn48fBod+kmbYQfCajr5JikJyCcRHZNMDAe82Fo1+qRHrtstCguIrRBiIS1L
	 oVU2QOFolokmZ+cnzWRqVT1ptCrErQFRBlC5msCwHAk13Oa06+ThpqOOeZtzjN7fGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323536;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pgPHlhv0pOKciX1us8AZEfQoM/9UguQz1wUUKzdSCLI=;
	b=ekOLhsIIwI6TMmzIhk6+k3e3Mf2MGH9PDJsxhPHobNjKD7dtx4IHjwEkaUEbP4PBk047
	 Zx7Ip/NPwLG9Dszq+yFkiZztFb4Q+Z32N1hvcBSU1kB1dc3F6KFqF4Zlw+4qDnLHCcsB1
	 uhnCepC+0LWx5MEVD5Yf+KmodDx/VKjOss+Y7zu5mWrkDcwv0aJTe9CskUyQ2KyhKISK+
	 6nnpQIayXeWNezJjdXx7zDpx+wvB3TNQwZq+piT2BF/41bAW3H8sXmmXX1VeEAHfwmAfX
	 zDtLEBa5vUATuFt7w6zJoCKlj6ZNSZ3pcqKpGRuTIET6TjoN2HVITdqcstEJR2KxcuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw5IBcPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DE5606A68B
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 18:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw5IBcPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBEA1F0089B
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 18:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323536;
	bh=pgPHlhv0pOKciX1us8AZEfQoM/9UguQz1wUUKzdSCLI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hw5IBcPKXjPV5HSDtVyvErTC9ukN31O+Q0tFTfAf2H9h5HZFFyo88OwSCO5dQez5n
	 cAV0YtAeRJ7XA2OXW7ky6+SyPoXt9YaZ7lrqkj92t5KRezshg0pu0sMN4Bvi6f+0eV
	 Z0z/nDrLZ8V+zRSi/gYHCGxSE3xfQUTmB9L7ipZA9BdSVQi9Aqr/g8sH5UkXbH0lQY
	 etpAG9EPVoiY3+EZFEPk3q3nSTwf0UAumujhUnb2A5g6jhkMJuA3qYSRQy2Ew1voNo
	 YT/yBEgT8UNb06+n2YNzmuKxXc5zqMWDvtfxkIITETsNDoJttE81PVyte4+PeX19wB
	 atbpjd9fODJSA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso37236e87.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 10:45:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXzAoF8ol5yFT0FHs1MZ9l4ENeQ2ZOSBZ1R8n3/8dGzuf61sk3c0ytML/VFWuBx61SK8CFwSC9QQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+A251IEcR8/fibZzJ+KznaSNR1QQcgbcsuSzGuCtxDvHABMkuu
	ZvnDVhk8HlC8t/u5n9CiMBkICPahIMJRZUg6NTfwve5EAAIJ9PE0wMxHJsss2Rh/ptZGTsOwY/F
	HW+lYCphCwovR+pv6QA/15cyql3e//fM=
X-Received: by 2002:a05:6512:3d9f:b0:5c1:ad16:2100 with SMTP id
 2adb3069b0e04-5c1bc6912a7mr12855168e87.8.1796323534513; Thu, 03 Dec 2026
 10:45:34 -0800 (PST)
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
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 19:45:21 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gUL67FTgpF4uSt+FhwwHrP9gKeHA=fht-MYU3iHDZ4cg@mail.gmail.com>
X-Gm-Features: Aa3M54phVzqNj0s9vLG1uM2D1kcESspgd4oUpuFZWJiGi7PZeR25U4Gfk6US64Y
Message-ID: <CAJZ5v0gUL67FTgpF4uSt+FhwwHrP9gKeHA=fht-MYU3iHDZ4cg@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 5:51=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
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

Now it complains about something else:

https://sashiko.dev/#/patchset/20261203165132.455351-1-ulf.hansson%40oss.qu=
alcomm.com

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
>
