Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301125;
	b=kEWt6GuGWzH4Q1ro7Qlr/MIEILnQfNssGMiWD9+IzucsB7Er6MmLA9bQWj3LSmCGwP/y
	 OKtPXatTwGlvTGSt9hUS9WhnlWrJLTvkgfhCWtSjskgPdkFx+OZlM2A2UJSk73MynYmMV
	 h3uZAS/0p41/0GL9JTOUcEZohVXP+PUCBfQe/TND/6MG2Tgr1SoTEWRIx9oYXWgme7PQe
	 Ednq/ARJ2zbia35wAc13HjncywCGgZLmBFigUjtdSoJ3T4JVopwjywI88NRi7KDQuZuHZ
	 /ZpRtHjHqphkbahob6kJzgKnFpPIs1EfsbHT1hTGHRqEcper48ACh9WbrVKPDeFqKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301125;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OOPO8Z8V89os1qPVt7VsNfxBdTN2pZBfAEX4rTIdIQY=;
	b=WjGlXsmcUrqbsyouSZOB8lh7NmWiuilId/BCeYYTlbkdvVMpv2JYZwrjsnQagSYDYORk
	 jYe4ZG6J96JwKrGbE1T0asB54mcSRXAHkycDVrp1TrY/CLWIs0w1tYcBGxkFiYOmFDLWY
	 Am6Ssd5o7ANpfXolth/zawp63G0DoyE6tj8UhnIlLVrF9KR3VcU1A2X3qDmVsFHqGdire
	 SKYevN/2xjs7rF9ZpUUGLnrMfdHMiDFiyrwaYUnC1JyJr8YrgCXOhE2lqD6dCW5P7UzU7
	 xvvqUVV2w+qmXPaeptsFZatS0Hrq8W5Jl58ZaI0LrIR+4lqeHVCp20PtLsFFbDJGc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqN2cdic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A10E606A683
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 12:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqN2cdic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DB21F00893
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 12:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301124;
	bh=OOPO8Z8V89os1qPVt7VsNfxBdTN2pZBfAEX4rTIdIQY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CqN2cdicV9aw8ntyU3SHBFkOlBgJqO5yNU518J7DzgQEdFlmLRDYg6/evwY3aF5aV
	 4BUXhim7XBFS0f07uy0979ySj16oSGoUn2Rn2ODGg4f1VTIN4XG4RsI1Arnp2ko2K9
	 /QAYemjFLRkoP5mluq947MtPSJgAykA+pTbFGgq3ABK4iUhNN5yORRpDd+1FTFRe4H
	 Rwm1z2dxZFfXPfOGmlnSsky6mu/7GKSIKoflK5c1WL0TPJoXtfJ1WzW2uJVNz23Z26
	 J4W8oCqhoVechhUxa65ydq7QoOIdjmt5f59BSGmvFz+GspCqkBTIQP3q5pyS5Xfe8o
	 Jz+wXp/auNCZw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso10142918e87.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 04:32:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2Mq7uPsonPGus2UKYwtLqd1oKDpOnIyZn3tOWjT0I9EF9GSeFzXnIcLgnrkm0CJEl5q1AM2TLHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Mj5Kb7RNUbqwcSRkFA068hrA/DQFigRSatGkOtHf37xLHcWI3
	7OvU8g/J19KspDUUAIhR7owuKqw/YTdgkF0mChv0NrYYvsxki/WD7eI2NJ0imfbUQQMpTwQeDWA
	a1SK7f6Ar9RmWWBNMQnTWNSxivZsk8fI=
X-Received: by 2002:a05:6512:b1d:b0:5c3:3af7:6d86 with SMTP id
 2adb3069b0e04-5c33af76d9amr6625844e87.11.1796301123395; Thu, 03 Dec 2026
 04:32:03 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 13:31:50 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iNyhmnDFfXUWU2h7xQorGGj+u9hru81BPAmduKRD_Vcw@mail.gmail.com>
X-Gm-Features: Aa3M54p5XeUc9UETRgkorFRdfNLq1E1clRIQPJTkKgpKzcqkbBr95kPuzMwWpXg
Message-ID: <CAJZ5v0iNyhmnDFfXUWU2h7xQorGGj+u9hru81BPAmduKRD_Vcw@mail.gmail.com>
Subject: Re: [PATCH] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:51=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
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
> Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>  drivers/base/core.c    | 25 ++++++++++++++-----------
>  include/linux/device.h |  2 ++
>  2 files changed, 16 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..693c5d645f83 100644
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
> @@ -1278,12 +1278,9 @@ void device_links_supplier_sync_state_resume(void)
>                 goto out;
>
>         list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sy=
nc) {
> -               /*
> -                * Delete from deferred_sync list before queuing it to
> -                * sync_list because defer_sync is used for both lists.
> -                */
>                 list_del_init(&dev->links.defer_sync);
>                 __device_links_queue_sync_state(dev, &sync_list);
> +               put_device(dev);

Sashiko has feedback on this change:

https://sashiko.dev/#/patchset/20261203115053.300760-1-ulf.hansson%40oss.qu=
alcomm.com

>         }
>  out:
>         device_links_write_unlock();
> @@ -1300,8 +1297,10 @@ late_initcall(sync_state_resume_initcall);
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
> @@ -1587,7 +1586,10 @@ void device_links_driver_cleanup(struct device *de=
v)
>                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
>         }
>
> -       list_del_init(&dev->links.defer_sync);
> +       if (!list_empty(&dev->links.defer_sync)) {
> +               list_del_init(&dev->links.defer_sync);
> +               put_device(dev);
> +       }
>         __device_links_no_driver(dev);
>
>         device_links_write_unlock();
> @@ -1867,7 +1869,7 @@ static int fw_devlink_dev_sync_state(struct device =
*dev, void *data)
>         dev_warn(sup, "Timed out. Forcing sync_state()\n");
>         dev_set_state_synced(sup);
>         get_device(sup);
> -       list_add_tail(&sup->links.defer_sync, data);
> +       list_add_tail(&sup->links.sync_list, data);
>
>         return 0;
>  }
> @@ -3249,6 +3251,7 @@ void device_initialize(struct device *dev)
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
