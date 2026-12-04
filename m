Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399610;
	b=tJO7IugspzwgQheZwskoIqHZEPFPzoC7Xo1hA32wTOTykRYxIrLE0U87YTjJlBhkePfk
	 7mYmxtK5yg3XtxIkBM+/71QvSBYzbrrBYeUgACrQz6roz9Fn+RAfPibqOyQFy0yk8auz0
	 RRq38QrRm2FMtrur5DLGBKoWuOajlcdYvi+JsmS7LDfpN70Lm5kDauC5MKmuYG3KV1jZA
	 rJMMX8/HU3nxzJO8rvoDnqBcHbpF1/rhXOdmMulM57fG0ULLXiQoQicDZvgmRmqtyRqiQ
	 7RXvX+o+5/Cnj7vS8k7qqxVbhFfZo02z5cAtSTageqI0nWdi79tYz2ZAcwUsAsV/USg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FUsWs920JrVkYLbbTjj6QnZbe2l3nX1V9IKqyhXfJKE=;
	b=pYiopdZPYr/3/X53bB14CoOXlgKNAG9U+AFcy9wUrQ/qDx+0mMPSKY9DtZk7QYMBamuq
	 08wYRUCD0j7K3O5bkpApjaxEslbXHmj+48ULfA2ysZYUQgS8t5TUyT7vdj+0mwya3syYm
	 Cva42ZUO9tCcnzTI79ivrsLBI+XRS7W9dIrrld6B/CbmDkIOoUIHzhXzOoMM15clYwKmd
	 VjQvrJ618YjOyufvNPj7q8q65IXwXPaRWUo1MRDWFe1LF8jwyya4B/BmhkmrCwTaLrgqt
	 BaiQGyHErsa/DnjBTYf8WuNyRcWFZpX/lOi3wCq/x00BbSa9EdhcBVcEGN53Fc6V5Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8nzdIei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC4E60A260F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC4E60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8nzdIei
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b60552bebaso10453887b3.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399608; cv=none;
        d=google.com; s=arc-20260327;
        b=fx3Df/WQ6m7sqAbw0ik21c109kJfO0L2hxzYk+rl5Ort2Q7iTeeifSGPUV5rgmISYa
         SFefe4+dSauWWVNE6XspamXRSwEPrGCj70ftWs9OzL67G45+ApKzJSMmAO8Qmm37W8OQ
         zQwmP21f0zXjipKDKrzX/M3ggTCqZPE76H0/WGjrD8PszUrJTijDIw4C4YpB9nsPJjw1
         t2WPxOHa+YAu5T26Lp6uqRDY10psfjRBZnlEMmvqHdzvN2gJvrLSTVI/CiH7g2E6fw+W
         8rQilNK33G058APr4J1Na0CHP/f/sG9vfZAf58Y6kyHd9cYLsddxh6vV1qh9M8u8eQqt
         WDBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FUsWs920JrVkYLbbTjj6QnZbe2l3nX1V9IKqyhXfJKE=;
        fh=iRDRQasz9F06lNv8wi/+Yb+Oegy15s7oUagvhjdf6kk=;
        b=F0Q05gt6gplq/N5r0VYXnsTVavZykp6PCN2l1iju+8jIAjhkc6BkRHcz6gac4cE9zV
         4TrOypczd0Ch2Sm3fxC+A4FKQUYqQyrsZZhXB4sNfndggs+NeINaqiI9Nce+G9sd8HPC
         1f1G5YLM7IL2Jq83/lvarWZDOLmgQZY/0RuvICD7tjGQbF9xrWhCGA9MRGPm00ChSpoc
         KyoWbTqGfeTaBJ/JsWBty+akXcNiJWztJTdW3FLY7z39TIKQsDU+RFajlQ7TJCX/0M52
         dL01r7nZQUtPWYpJIe3KbtfXoTB68U4CbVfIrgkgVT6AXHyaxvS5qH4DoxZTCa+6KCJn
         4mjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399608; x=1797004408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FUsWs920JrVkYLbbTjj6QnZbe2l3nX1V9IKqyhXfJKE=;
        b=i8nzdIeiNXFvzy1A5qgj5NKPp/YG7jszE6egca7z1pWnWsjWHN+fmoXIlFPhh1ESao
         hzr6iJhbGVJtOxFCx704pTcztPXbKs9wL0EYTehWihPLVbeCrupYducaH/1rfgMk2rP7
         QSYUs7QppW0aOuASlrLaPAkVe5/OX/U01xyVKCEY6nxZ52VZkWDQfFl4h636sqfKfQO2
         UUhriHhwq6hNS+XsDAtzH+wxQInfSnupb4nIIKoC/cs08foaWk2hfEa9UIstArxsM4/H
         0+vAXtv/11jvjSYLzfN+SJnZ4jNtRM762h7R/D2PlwgZJ0ITHmh7RA2GVK3GmkpubxdM
         cI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399608; x=1797004408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUsWs920JrVkYLbbTjj6QnZbe2l3nX1V9IKqyhXfJKE=;
        b=cTReVZEq114EVNjGmi0Xx71zv3WGkPT/iuhygfgedo3SQvYhdKC0TeupEjb9eD62YY
         2R3bpVGoyR85RWf/qw/TRISZ9Fefh6fEJ+/xzSZdUmr74yzKlYJnrPvYPuefiIVe8Qoj
         1unk7QGKzl/6K3AUAoltJX3LJQQUKpjujgYXNfaWdG73Rzvym/56xox2FUW3fPWo73vT
         0SrJMqzL1fXxv3733JFCXZpLBYOcBKxPgT4zrLfkoXP8cyNgPqzxQxFLPpwyYPk/BAZv
         gZJMeQ9EIQp6o79tOM5PoA0RBYiz99NCDpwijn3gvzyOthQKJPYzeVn4BJsmDql1QcIG
         KAcA==
X-Forwarded-Encrypted: i=1; AL+hErFyVyaaW3mapw4UOvg/H15RqAjDF/yItajUUsFToZpzo7cmBYFndbICbg1bqBQiQ20nUewxh5IPNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEu/azXi1HF1racEZ+25yZ9dLv6rLm8xUygEg45JpfnrJHDlcSe
	zA7vrbcxK8ozqrZfsEIxcbNWOdiZxj6fiUbQu9xnE31tW5+XNcnIKVvL0cEreVXWdhiHgJm3VzL
	LMuDJduyHML3rJNaXXRANXROzQ1WSL0w=
X-Gm-Gg: AZFdTZcNpolzkiBC1GTjxxmm4KfAoRuaf0ocrZDmm2IFukg/BxxJDR1K+hSuINvJOUo
	9siffmxxGiHmI6RvcsEX3zGnNoxkfQfOceOznGL7MxACwsd6VsaOJjX2U9GIonU3QWni3icYlS8
	jQR4CXN9LizQLSB0c4w+BRfYUzs5kQuamByGqCzOe4n2aUYSI6dg5IW25wA6UxRs3rcUYZGKyV5
	FPGllB65h1pXMvc7KCUfHmah2RVo/Wz6Ggx2ngPilqayfs83iOV0eAEyxFoizxuF6ZI1n9kjsCj
	7nx3PRq53vNufwG7WDuLP1d5CrRJGrQfpghN/zGv8A2mi0psIsLbyORaBtfCQgxyyEXysC0b9Dd
	wxY1j0kTOcN1H8Xghb2uD72ZicAKSJcl/hqQZdFoiFlsQlK80R+XAsyMEAZTIAxFBbaEJ6lM0gu
	IFE9W/lhsFw7jx0DCxSGU3QkhHYrejV+AzLGsObTxfEln9LO+qZY8nyQvskwisPN2yRc/BbN4Ab
	keUIEMB
X-Received: by 2002:a05:690c:3510:b0:8b1:f47:9c07 with SMTP id
 00721157ae682-8b660d4724fmr13560907b3.25.1796399608451; Fri, 04 Dec 2026
 07:53:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com> <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
In-Reply-To: <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:53:17 -0500
X-Gm-Features: Aa3M54rc1EQFYyAxM5JwsOS1uomEKEUarhnZKurOBoDTSwDICueLvz3xF0TD0KA
Message-ID: <CABBYNZ+FRuQ8Yw7ZNFZ17nra6h8XNne+xLsmKqkm=CUorqbe8w@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] Bluetooth: hci_qca: Add auxiliary driver for PCIe
 M.2 modules
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Song Xue <song.xue_1@nxp.com>, Alex Zhou <alex.zhou@nxp.com>, 
	Amitkumar Karwar <amitkumar.karwar@nxp.com>, Neeraj Kale <neeraj.sanjaykale@nxp.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	Wei Deng <wei.deng@oss.qualcomm.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rahul Samana <rahul.samana@oss.qualcomm.com>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 7:20=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> The QCA2066, WCN6855 and WCN7850 combo modules expose Bluetooth over
> UART. Since these modules are attached over PCIe, these are not described
> in firmware like devicetree. So these modules are discovered at runtime
> over PCIe by the power sequencing driver, which allocates the UART serdev
> and creates an auxiliary device carrying that transport and the power
> sequencing target to power up the Bluetooth function.
>
> Add an auxiliary driver that binds to this device. It reuses the serdev
> provided by the producer, brings up the controller through the existing
> UART transport with hci_uart_register_device() and drives power through
> the sequencer obtained with devm_pwrseq_get().
>
> Add a shared header describing the auxiliary device so that the power
> sequencing driver and hci_qca agree on its layout.
>
> Tested-by: Wei Deng <wei.deng@oss.qualcomm.com> # QCC2072 over UART
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> ---
>  MAINTAINERS                       |   1 +
>  drivers/bluetooth/Kconfig         |   1 +
>  drivers/bluetooth/hci_qca.c       | 105 ++++++++++++++++++++++++++++++++=
++++++
>  include/linux/pwrseq/pcie-m2-bt.h |  38 ++++++++++++++
>  4 files changed, 145 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 09713dc4c6a7..d670f691b6da 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -22219,6 +22219,7 @@ S:      Maintained
>  F:     Documentation/devicetree/bindings/connector/pcie-m2-e-connector.y=
aml
>  F:     Documentation/devicetree/bindings/connector/pcie-m2-m-connector.y=
aml
>  F:     drivers/power/sequencing/pwrseq-pcie-m2.c
> +F:     include/linux/pwrseq/pcie-m2-bt.h
>
>  POWER STATE COORDINATION INTERFACE (PSCI)
>  M:     Mark Rutland <mark.rutland@arm.com>
> diff --git a/drivers/bluetooth/Kconfig b/drivers/bluetooth/Kconfig
> index b18482b5677f..c77f526495e5 100644
> --- a/drivers/bluetooth/Kconfig
> +++ b/drivers/bluetooth/Kconfig
> @@ -258,6 +258,7 @@ config BT_HCIUART_QCA
>         depends on BT_HCIUART_SERDEV
>         select BT_HCIUART_H4
>         select BT_QCA
> +       select AUXILIARY_BUS
>         help
>           The Qualcomm Atheros protocol supports HCI In-Band Sleep featur=
e
>           over serial port interface(H4) between controller and host.
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index d51db761f5a6..1212520ab6f0 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -16,6 +16,7 @@
>   */
>
>  #include <linux/kernel.h>
> +#include <linux/auxiliary_bus.h>
>  #include <linux/clk.h>
>  #include <linux/completion.h>
>  #include <linux/debugfs.h>
> @@ -29,6 +30,7 @@
>  #include <linux/acpi.h>
>  #include <linux/platform_device.h>
>  #include <linux/pwrseq/consumer.h>
> +#include <linux/pwrseq/pcie-m2-bt.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/serdev.h>
>  #include <linux/string_choices.h>
> @@ -2920,15 +2922,118 @@ static struct serdev_device_driver qca_serdev_dr=
iver =3D {
>         },
>  };
>
> +static int qca_bt_aux_probe(struct auxiliary_device *adev,
> +                           const struct auxiliary_device_id *id)
> +{
> +       struct pcie_m2_bt_auxdev *bt_auxdev =3D to_pcie_m2_bt_auxdev(adev=
);
> +       struct serdev_device *serdev =3D bt_auxdev->serdev;
> +       const struct qca_device_data *data;
> +       struct device *dev =3D &adev->dev;
> +       struct qca_serdev *qcadev;
> +       struct hci_dev *hdev;
> +       bool controllable;
> +       int err;
> +
> +       data =3D (const struct qca_device_data *)id->driver_data;
> +       if (!data)
> +               return -ENODATA;
> +
> +       qcadev =3D devm_kzalloc_obj(dev, *qcadev);
> +       if (!qcadev)
> +               return -ENOMEM;
> +
> +       qcadev->serdev_hu.serdev =3D serdev;
> +       qcadev->btsoc_type =3D data->soc_type;
> +       serdev_device_set_drvdata(serdev, qcadev);
> +
> +       qcadev->pwrseq =3D devm_pwrseq_get(dev, bt_auxdev->pwrseq_target)=
;
> +       if (IS_ERR(qcadev->pwrseq))
> +               return dev_err_probe(dev, PTR_ERR(qcadev->pwrseq),
> +                                    "failed to acquire power sequencer\n=
");
> +
> +       /*
> +        * When the host cannot gate the BT power individually, treat it =
as
> +        * always-on.
> +        */
> +       controllable =3D pwrseq_is_controllable(qcadev->pwrseq);
> +       if (!controllable) {
> +               err =3D pwrseq_enable(qcadev->pwrseq);
> +               if (err)
> +                       return dev_err_probe(dev, err,
> +                                            "failed to power on BT devic=
e\n");
> +               qcadev->pwrseq =3D NULL;
> +       }
> +
> +       err =3D hci_uart_register_device(&qcadev->serdev_hu, &qca_proto);
> +       if (err)
> +               return dev_err_probe(dev, err,
> +                                    "failed to register hci_uart device\=
n");
> +
> +       hdev =3D qcadev->serdev_hu.hdev;
> +
> +       if (controllable) {
> +               hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
> +               hdev->shutdown =3D qca_hci_shutdown;
> +       }
> +
> +       if (data->capabilities & QCA_CAP_WIDEBAND_SPEECH)
> +               hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
> +
> +       if (!(data->capabilities & QCA_CAP_VALID_LE_STATES))
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
> +
> +       if (data->capabilities & QCA_CAP_HFP_HW_OFFLOAD)
> +               qcadev->support_hfp_hw_offload =3D true;
> +
> +       auxiliary_set_drvdata(adev, qcadev);
> +
> +       return 0;
> +}
> +
> +static void qca_bt_aux_remove(struct auxiliary_device *adev)
> +{
> +       struct qca_serdev *qcadev =3D auxiliary_get_drvdata(adev);
> +
> +       hci_uart_unregister_device(&qcadev->serdev_hu);
> +}
> +
> +static const struct auxiliary_device_id qca_bt_aux_id_table[] =3D {
> +       {
> +               .name =3D "pwrseq_pcie_m2.qca2066-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_qca2066,
> +       },
> +       {
> +               .name =3D "pwrseq_pcie_m2.wcn6855-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_wcn6855,
> +       },
> +       {
> +               .name =3D "pwrseq_pcie_m2.wcn7850-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_wcn7850,
> +       },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(auxiliary, qca_bt_aux_id_table);
> +
> +static struct auxiliary_driver qca_bt_aux_driver =3D {
> +       .name =3D "qca_bt",
> +       .probe =3D qca_bt_aux_probe,
> +       .remove =3D qca_bt_aux_remove,
> +       .id_table =3D qca_bt_aux_id_table,
> +};
> +
>  int __init qca_init(void)
>  {
>         serdev_device_driver_register(&qca_serdev_driver);
>
> +       auxiliary_driver_register(&qca_bt_aux_driver);
> +
>         return hci_uart_register_proto(&qca_proto);
>  }
>
>  int __exit qca_deinit(void)
>  {
> +       auxiliary_driver_unregister(&qca_bt_aux_driver);
> +
>         serdev_device_driver_unregister(&qca_serdev_driver);
>
>         return hci_uart_unregister_proto(&qca_proto);
> diff --git a/include/linux/pwrseq/pcie-m2-bt.h b/include/linux/pwrseq/pci=
e-m2-bt.h
> new file mode 100644
> index 000000000000..39e7475d7962
> --- /dev/null
> +++ b/include/linux/pwrseq/pcie-m2-bt.h
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com=
>
> + */
> +
> +#ifndef __POWER_SEQUENCING_PCIE_M2_BT_H__
> +#define __POWER_SEQUENCING_PCIE_M2_BT_H__
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/container_of.h>
> +
> +struct serdev_device;
> +
> +/**
> + * struct pcie_m2_bt_auxdev - Auxiliary device for the Bluetooth functio=
n of a
> + *                            PCIe M.2 module.
> + * @adev: Auxiliary device.
> + * @serdev: Serdev device representing the UART transport. Allocated and=
 owned
> + *          by the producer (power sequencing driver).
> + * @pwrseq_target: Power sequencing target the consumer requests to powe=
r up the
> + *                 Bluetooth function.
> + *
> + * On M.2 modules exposing Bluetooth over UART, the controller is not de=
scribed
> + * in firmware. The power sequencing driver detects the module over PCIe=
 and
> + * publishes this auxiliary device so that the Bluetooth driver can bind=
 to the
> + * pre-allocated serdev transport and drive power sequencing.
> + */
> +struct pcie_m2_bt_auxdev {
> +       struct auxiliary_device adev;
> +       struct serdev_device *serdev;
> +       const char *pwrseq_target;
> +};
> +
> +#define to_pcie_m2_bt_auxdev(_adev) \
> +       container_of(_adev, struct pcie_m2_bt_auxdev, adev)
> +
> +#endif /* __POWER_SEQUENCING_PCIE_M2_BT_H__ */
>
> --
> 2.53.0
>

Netdev sashiko flagged quite a few problems with these changes:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-pci-m2-bt-rewo=
rk-v2-0-922fcad88987%40oss.qualcomm.com

Please watch over these reviews, I won't merge until it is all green
with sashiko.

--=20
Luiz Augusto von Dentz
