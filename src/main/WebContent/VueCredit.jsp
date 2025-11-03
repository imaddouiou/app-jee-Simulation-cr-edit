<%@page import="web.CreditModel"%>
<%
CreditModel model = (CreditModel) request.getAttribute("creditModel");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="utf-8">
<title>Crédit Bancaire</title>

<!-- Bootstrap 4 -->
<link rel="stylesheet" type="text/css" href="css/bootstrap.min.css" />
<link rel="stylesheet" type="text/css" href="css/style.css" />
</head>
<body class="bg-light">
	<p class="sapcer"></p>
	<div class="container">
		<div class="col-md-6 col-xm-12 col-sm-6 col-md-offset-6">
			<div class="panel-body border border-primary">
				<div class="panel-heading">Simulation du créedit</div>
				<div class="panel-body">
					<form action="calculerMendualite.do" method="post">
						<div class="form-group">
							<label class="control-label">Montant: </label> <input
								class="form-control" type="text" name="montant"
								value="<%=model.getMontant()%>">
						</div>
						<div class="form-group">
							<label class="control-label">Taux :</label> <input
								class="form-control" type="text" name="taux"
								value="<%=model.getTaux()%>">
						</div>
						<div class="form-group">
							<label class="control-label">Duree :</label> <input
								class="form-control" type="text" name="duree"
								value="<%=model.getDuree()%>">
						</div>
						<button class="btn btn-danger">Calculer</button>
					</form>
					<div class="sapcer">
						<label>Mensualite =</label> <label><%=model.getMensualite()%></label>
					</div>
				</div>
			</div>
		</div>
	</div>
	<p></p>

</body>
</html>
